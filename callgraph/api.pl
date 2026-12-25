:- style_check(-singleton).

:- [ 'predicates/callgraph/java/dispatch' ].
:- [ 'predicates/callgraph/java/overload' ].
:- [ 'predicates/callgraph/golang/dispatch' ].
:- [ 'predicates/callgraph/nodejs/dispatch' ].
:- [ 'predicates/callgraph/nodejs/module' ].
:- [ 'predicates/callgraph/class_method' ].
:- [ 'predicates/callgraph/return_value' ].
:- [ 'predicates/callgraph/php/laravel' ].
:- [ 'predicates/callgraph/php/value' ].
:- [ 'predicates/callgraph/reach' ].

callgraph_callable_calls_callable(Caller, Callee) :- callgraph_java_dispatch(Caller, Callee).
callgraph_callable_calls_callable(Caller, Callee) :- callgraph_golang_dispatch(Caller, Callee).
callgraph_callable_calls_callable(Caller, Callee) :- callgraph_dispatch_nodejs(Caller, Callee).
callgraph_callable_calls_callable(Caller, Callee) :- callgraph_module_function(Caller, Callee).
callgraph_callable_calls_callable(Caller, Callee) :- callgraph_module_export(Caller, Callee).
callgraph_callable_calls_callable(Caller, Callee) :- callgraph_class_method(Caller, Callee).
callgraph_callable_calls_callable(Caller, Callee) :- callgraph_return_value(Caller, Callee).
callgraph_callable_calls_callable(Caller, Callee) :- callgraph_laravel_job(Caller, Callee).
callgraph_callable_calls_callable(Caller, Callee) :- callgraph_laravel_event(Caller, Callee).
callgraph_callable_calls_callable(Caller, Callee) :- callgraph_value_method(Caller, Callee).
