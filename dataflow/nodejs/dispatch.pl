:- style_check(-singleton).

% -----------------------------------------------------------------------------
% dataflow_dispatch_arg_to_param_nodejs( Arg, Param )
%
% A call through a dispatch table of methods ( `callgraph/nodejs/dispatch.pl` ) :
%
%     return handler.call( this, params );    Arg = params ( arg 1 )
%     archive( params ) { .. }                Param = params ( param 0 )
%
% `handler.call( this, .. )` binds `this` to arg 0, so arg I + 1 flows into
% param I of each method the table holds, the arg bound.

dataflow_dispatch_arg_to_param_nodejs(Arg, Param) :-
    kb_arg_i_for_call(Arg, Index, Call),
    Index >= 1,
    callgraph_dispatch_callee_nodejs(Call, Method),
    ParamIndex is Index - 1,
    kb_param_i_of_callable(Param, ParamIndex, Method).
