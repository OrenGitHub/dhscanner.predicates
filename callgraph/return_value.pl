:- style_check(-singleton).

% -----------------------------------------------------------------------------
% callgraph_return_value_callee( Call, Callee )
%
% A method called on the value another call returns
% ( `kb_call_method_of_return_value( Call, Method, Inner )` ), when that value
% is an instance of a 1st party class ( `callgraph_value_class/3` ) :
%
%   ( new Report( $id ) )->run()           --> Report.run
%   $order->service()->ship()              --> OrderService.ship
%       class Order { function service() { return new OrderService( $this ); } }
%   $this->service->ship()->notify()       --> OrderService.notify
%       class OrderService { function ship() { .. return $this; } }
%
% The callee is looked up from that class, nearest definition first
% ( `callgraph_java_lookup/3` ). A value no 1st party class types gives no
% edge.
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_return_value/3.
:- dynamic kb_call_method_of_1st_party_imported_name/4.
:- dynamic kb_callable_returns_value/2.

callgraph_return_value_callee(Call, Callee) :-
    kb_call_method_of_return_value(Call, Method, Inner),
    callgraph_value_class(Inner, Class),
    callgraph_java_lookup(Class, Method, Callee).

% -----------------------------------------------------------------------------
% callgraph_value_class( Value, Class )
%
% The call `Value` returns an instance of the 1st party `Class` : it builds
% one ( `new Class( .. )` ), or it calls a 1st party method that returns one
% ( `return new Class( .. )`, `return $this` ), any number of calls deep
% ( a fluent chain of `return $this` methods ). Tabled : a chain is walked
% once, and a cycle ends.

:- table callgraph_value_class/2.
callgraph_value_class(New, Class) :-
    kb_call_method_of_1st_party_imported_name(New, '__construct', Name, File),
    kb_class_def(Class, Name, File).
callgraph_value_class(Call, Class) :-
    callgraph_call_callee_once(Call, Callee),
    kb_callable_returns_value(Callee, Returned),
    callgraph_returned_class(Callee, Returned, Class).

% `return $this` returns the class's own location
callgraph_returned_class(Callee, Returned, Class) :-
    kb_method_of_class(Callee, Returned),
    !,
    Class = Returned.
callgraph_returned_class(_, Returned, Class) :-
    callgraph_value_class(Returned, Class).

% the 1st party method a call resolves to, without virtual dispatch
callgraph_call_callee_once(Call, Callee) :-
    callgraph_class_method_callee(Call, Callee).
callgraph_call_callee_once(Call, Callee) :-
    callgraph_java_receiver_class(Call, Class, Method),
    callgraph_java_lookup(Class, Method, Callee).
callgraph_call_callee_once(Call, Callee) :-
    callgraph_return_value_callee(Call, Callee).
callgraph_call_callee_once(Call, Callee) :-
    callgraph_value_method_callee(Call, Callee).

% -----------------------------------------------------------------------------
% callgraph_return_value( Caller, Callee )
%
% The one hop callable edge ( wired into `callgraph_callable_calls_callable/2` ).

callgraph_return_value(Caller, Callee) :-
    kb_called_from(Call, Caller),
    callgraph_return_value_callee(Call, Callee).
