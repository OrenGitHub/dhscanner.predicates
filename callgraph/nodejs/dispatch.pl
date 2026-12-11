:- style_check(-singleton).

% -----------------------------------------------------------------------------
% A dispatch table of methods, called through `Function.prototype.call`.
%
%     perform( action, params ) {
%         const handler = this.handlerOf( action );       Inner ( a 1st party method call )
%         return handler.call( this, params );            Call : arg 1 -> param 0
%     }
%     handlerOf( action ) {
%         const handlers = { archive: this.archive, purge: this.purge };   method references
%         return handlers[ action ];                      returned
%     }
%     archive( params ) { .. }                            Method
%
% `handler.call( this, params )` runs the method `handler` holds with `this`
% bound to arg 0 : arg I + 1 binds param I. The methods it may hold are the
% ones the inner method returns : every method of its class read by
% reference ( `kb_field_read_of_class/3` ) that reaches a returned value
% within a few edges. Not narrowed by the key ( `action` ) : every method
% of the table is a callee.

:- dynamic kb_call_method_of_return_value/3.
:- dynamic kb_field_read_of_class/3.
:- dynamic kb_callable_returns_value/2.
:- dynamic kb_method_of_class/2.
:- dynamic kb_method_has_name/2.

% -----------------------------------------------------------------------------
% callgraph_dispatch_nodejs( Caller, Callee )
%
% `Caller` calls the method `Callee` through a dispatch table.

callgraph_dispatch_nodejs(Caller, Callee) :-
    kb_called_from(Call, Caller),
    callgraph_dispatch_callee_nodejs(Call, Callee).

% -----------------------------------------------------------------------------
% callgraph_dispatch_callee_nodejs( Call, Method )
%
% `Call` is `X.call( .. )` on the value a 1st party method returns, and
% `Method` is a method that value may be.

callgraph_dispatch_callee_nodejs(Call, Method) :-
    kb_call_method_of_return_value(Call, call, Inner),
    callgraph_class_method_callee(Inner, Lookup),
    kb_method_of_class(Lookup, Class),
    kb_callable_returns_value(Lookup, Returned),
    kb_field_read_of_class(Reference, Name, Class),
    kb_method_of_class(Method, Class),
    kb_method_has_name(Method, Name),
    dataflow_intra_path(Reference, Returned, _).
