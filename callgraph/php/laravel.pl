:- style_check(-singleton).

% -----------------------------------------------------------------------------
% callgraph_laravel_job_callee( Call, Callee )
%
% A Laravel job ( or queued listener ) dispatched by its static `dispatch`
% family ( trait `Illuminate\Foundation\Bus\Dispatchable` ) runs its
% `handle` method, in the queue worker or right away :
%
%   ExportReport::dispatch( $company, $user );     --> ExportReport.handle
%   dispatch( new ExportReport( $company ) );       --> ExportReport.handle
%
% The constructor gets the args ( `ExportReport::dispatch( .. )` builds the
% job ) : it is a callee too. The queue hop itself is not in the kb, so this
% is an over approximation of when it runs, never of what runs.
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_1st_party_imported_name/4.
:- dynamic kb_call_resolved/2.
:- dynamic kb_arg_i_for_call/3.

callgraph_laravel_job_callee(Call, Callee) :-
    kb_call_method_of_1st_party_imported_name(Call, Dispatch, Name, File),
    callgraph_laravel_dispatch(Dispatch),
    kb_class_def(Class, Name, File),
    member(Method, ['handle', '__construct']),
    callgraph_java_lookup(Class, Method, Callee).
callgraph_laravel_job_callee(Call, Callee) :-
    member(Helper, ['dispatch', 'dispatch_sync']),
    kb_call_resolved(Call, Helper),
    kb_arg_i_for_call(New, 0, Call),
    kb_call_method_of_1st_party_imported_name(New, '__construct', Name, File),
    kb_class_def(Class, Name, File),
    callgraph_java_lookup(Class, 'handle', Callee).

callgraph_laravel_dispatch('dispatch').
callgraph_laravel_dispatch('dispatchSync').
callgraph_laravel_dispatch('dispatchNow').
callgraph_laravel_dispatch('dispatchIf').
callgraph_laravel_dispatch('dispatchUnless').
callgraph_laravel_dispatch('dispatchAfterResponse').

callgraph_laravel_job(Caller, Callee) :-
    kb_called_from(Call, Caller),
    callgraph_laravel_job_callee(Call, Callee).

% -----------------------------------------------------------------------------
% callgraph_laravel_event_callee( Call, Callee )
%
% A Laravel event fired by the `event` helper ( or its static `dispatch`,
% trait `Illuminate\Foundation\Events\Dispatchable` ) runs the `handle` of
% every listener the 1st party event service provider maps it to, in its
% `$listen` property ( `callgraph_laravel_listener/2` ) :
%
%   class EventServiceProvider extends ServiceProvider {
%       protected $listen = [ PostWasPublished::class => [ NotifyFollowers::class ] ];
%   }
%   event( new PostWasPublished( $post ) );      --> NotifyFollowers.handle
%   PostWasPublished::dispatch( $post );         --> NotifyFollowers.handle
% -----------------------------------------------------------------------------

:- dynamic kb_field_write_of_class/3.
:- dynamic kb_field_read_of_1st_party_imported_name/4.
:- dynamic kb_class_has_3rd_party_super/3.
:- dynamic kb_class_has_1st_party_super/3.

callgraph_laravel_event_callee(Call, Callee) :-
    callgraph_laravel_fired_event(Call, Event),
    callgraph_laravel_listener(Event, Listener),
    callgraph_java_lookup(Listener, 'handle', Callee).

% the 1st party `Event` that `Call` fires
callgraph_laravel_fired_event(Call, Event) :-
    kb_call_resolved(Call, 'event'),
    kb_arg_i_for_call(New, 0, Call),
    kb_call_method_of_1st_party_imported_name(New, '__construct', Name, File),
    kb_class_def(Event, Name, File).
callgraph_laravel_fired_event(Call, Event) :-
    kb_call_method_of_1st_party_imported_name(Call, 'dispatch', Name, File),
    kb_class_def(Event, Name, File),
    callgraph_laravel_listener(Event, _).

% `Listener` is in the list `$listen` maps `Event` to : an item
% `<dhscanner-instrumentation>[array-item]( E::class, [ .., L::class, .. ] )`
% of the array a provider class writes to its field `listen`
:- table callgraph_laravel_listener/2.
callgraph_laravel_listener(Event, Listener) :-
    kb_field_write_of_class(Map, 'listen', Provider),
    callgraph_laravel_event_provider(Provider, 8),
    kb_call_resolved(Map, '<dhscanner-instrumentation>[arrayify]'),
    kb_arg_i_for_call(Item, _, Map),
    kb_call_resolved(Item, '<dhscanner-instrumentation>[array-item]'),
    kb_arg_i_for_call(Key, 0, Item),
    callgraph_laravel_class_value(Key, Event),
    kb_arg_i_for_call(Listeners, 1, Item),
    kb_arg_i_for_call(Value, _, Listeners),
    callgraph_laravel_class_value(Value, Listener).

% `Provider` extends Laravel's event service provider, directly or through
% 1st party classes ( at most 8 deep )
callgraph_laravel_event_provider(Provider, _) :-
    kb_class_has_3rd_party_super(Provider, _, 'Illuminate.Foundation.Support.Providers.EventServiceProvider').
callgraph_laravel_event_provider(Provider, Depth) :-
    Depth > 0,
    Next is Depth - 1,
    kb_class_has_1st_party_super(Provider, Name, File),
    kb_class_def(Parent, Name, File),
    callgraph_laravel_event_provider(Parent, Next).

% `Arg` is `Class::class`, of a 1st party `Class`
callgraph_laravel_class_value(Arg, Class) :-
    kb_field_read_of_1st_party_imported_name(Arg, 'class', Name, File),
    kb_class_def(Class, Name, File).

callgraph_laravel_event(Caller, Callee) :-
    kb_called_from(Call, Caller),
    callgraph_laravel_event_callee(Call, Callee).
