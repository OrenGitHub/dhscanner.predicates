:- style_check(-singleton).

% -----------------------------------------------------------------------------
% Koa controller endpoint recognizers.
%
% A Koa controller action is a method of an object literal that takes the
% Koa context `ctx` ( `export default { async find(ctx) {..} }` ). Route
% tables name actions by string ( `handler : 'order.find'` ), so, like
% Rails, the recognizer goes by the convention, not by the route table :
% any object literal method whose first param is `ctx` is an action. Koa
% middlewares ( `( ctx, next ) =>` ) are plain lambdas, not object literal
% methods, so they stay out.
%
% The parser turns an object literal method into a lambda argument of the
% `dictify` call, with the method name prepended as param 0, so `ctx` is
% param 1. A `key : async ( ctx ) => ..` property is the value of a
% `<dhscanner-instrumentation>[kv]` pair, with `ctx` as param 0.
%
% Verb : `unknown`. Url : `{?}`, the route table is not joined yet ( its
% handler string would have to be split, which needs a kb fact ).

:- dynamic kb_param_has_name/2.
:- dynamic kb_param_i_of_callable/3.
:- dynamic kb_arg_i_for_call/3.
:- dynamic kb_call_resolved/2.

% -----------------------------------------------------------------------------
% endpoints_http_koa( Handler, Ctx )

endpoints_http_koa(Handler, Ctx) :-
    kb_param_has_name(Ctx, 'ctx'),
    kb_param_i_of_callable(Ctx, 1, Handler),
    kb_arg_i_for_call(Handler, _, Dict),
    kb_call_resolved(Dict, 'dictify').

endpoints_http_koa(Handler, Ctx) :-
    kb_param_has_name(Ctx, 'ctx'),
    kb_param_i_of_callable(Ctx, 0, Handler),
    kb_arg_i_for_call(Handler, 1, Pair),
    kb_call_resolved(Pair, '<dhscanner-instrumentation>[kv]').

% -----------------------------------------------------------------------------
% endpoints_user_input_koa( Ctx )
%
% `ctx.request.body`, `ctx.query`, `ctx.params`, `ctx.request.files` all
% hang off the context.

endpoints_user_input_koa(Ctx) :- endpoints_http_koa(_, Ctx).
