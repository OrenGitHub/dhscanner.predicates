:- style_check(-singleton).
:- dynamic kb_param_has_resolved_type/2.
:- dynamic kb_param_i_of_callable/3.
:- dynamic kb_var_has_resolved_type/2.

% -----------------------------------------------------------------------------
% callgraph_call_fits( Call, Callee )
%
% Java picks an overload by the static types of the args. The callgraph
% looks a method up by its name only ( `callgraph_java_lookup/3` ), so a call
% binds every overload of that name :
%
%     protected .. handleDeviceRPCRequest( .., String requestBody, .. ) {
%         JacksonUtil.toJsonNode( requestBody );          Call
%
%     public static JsonNode toJsonNode( String value )   the callee
%     public static JsonNode toJsonNode( Path file )      not a callee : Files.readAllBytes( file )
%
% ( ThingsBoard `AbstractRpcController.java` ). `Callee` fits `Call` unless
% some arg's type is known, the type of the param at that index is known,
% and no value of the one can be passed as the other
% ( `callgraph_types_disjoint/2` ). An unknown type on either side fits :
% the edge stays, so a lookup never drops a callee it cannot rule out.
%
% Known arg types : an arg that is a param or a local of the caller, by its
% declared type ( `kb_param_has_resolved_type/2`, `kb_var_has_resolved_type/2` ,
% `kb_arg_i_for_call/3` names the param / the local's declaration itself ) :
%
%     String in = body.get( "in" ).asText();      a local, 'java.lang.String'
%     JacksonUtil.toJsonNode( in );
%
% The parsers give the `java.lang` types and the primitives
% stable fqns ( `java.lang.String`, `int` as `java.lang.Integer` ).
%
% Only a final `java.lang` scalar ( `callgraph_java_scalar/2` ) is ever
% disjoint from another type : nothing else extends it, and it extends a
% short, known list. Every other pair of types ( interfaces, 1st party
% classes ) fits, subtyping is not modeled.
%
% Skipped : the nearest definition still hides the overloads of the supers
% ( `callgraph_java_lookup/3` ) : a subclass `foo( Path )` hides a super
% `foo( String )`, so the call gets no callee at all.
% -----------------------------------------------------------------------------

callgraph_call_fits(Call, Callee) :-
    \+ callgraph_call_misfits(Call, Callee).

callgraph_call_misfits(Call, Callee) :-
    kb_arg_i_for_call(Arg, Index, Call),
    callgraph_arg_type(Arg, ArgType),
    kb_param_i_of_callable(Param, Index, Callee),
    kb_param_has_resolved_type(Param, ParamType),
    callgraph_types_disjoint(ArgType, ParamType),
    !.

callgraph_arg_type(Arg, Type) :- kb_param_has_resolved_type(Arg, Type).
callgraph_arg_type(Arg, Type) :- kb_var_has_resolved_type(Arg, Type).

% no value of the one type can be passed as the other : one of them is a
% final java.lang scalar, and the other is neither the same kind of scalar
% ( a number widens to any number : `int` -> `long` ) nor one of its supers
callgraph_types_disjoint(Type, Other) :-
    callgraph_java_scalar(Type, Kind),
    callgraph_scalar_misfit(Kind, Other).
callgraph_types_disjoint(Other, Type) :-
    callgraph_java_scalar(Type, Kind),
    callgraph_scalar_misfit(Kind, Other).

callgraph_scalar_misfit(Kind, Other) :-
    Other \== 'Unknown',
    \+ callgraph_java_scalar(Other, Kind),
    \+ callgraph_java_scalar_super(Kind, Other).

callgraph_java_scalar('java.lang.String', text).
callgraph_java_scalar('java.lang.Boolean', flag).
callgraph_java_scalar('java.lang.Character', number).
callgraph_java_scalar('java.lang.Byte', number).
callgraph_java_scalar('java.lang.Short', number).
callgraph_java_scalar('java.lang.Integer', number).
callgraph_java_scalar('java.lang.Long', number).
callgraph_java_scalar('java.lang.Float', number).
callgraph_java_scalar('java.lang.Double', number).

callgraph_java_scalar_super(_, 'java.lang.Object').
callgraph_java_scalar_super(_, 'java.io.Serializable').
callgraph_java_scalar_super(_, 'java.lang.Comparable').
callgraph_java_scalar_super(_, 'java.lang.constant.Constable').
callgraph_java_scalar_super(text, 'java.lang.CharSequence').
callgraph_java_scalar_super(text, 'java.lang.constant.ConstantDesc').
callgraph_java_scalar_super(number, 'java.lang.Number').
callgraph_java_scalar_super(number, 'java.lang.constant.ConstantDesc').
