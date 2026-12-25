:- style_check(-singleton).

% -----------------------------------------------------------------------------
% Ghost api-framework controller endpoint recognizers.
%
% A Ghost api controller is an object literal of actions, each action an
% object literal whose `query( frame )` method does the work :
%
%   const controller = {
%     browse: {
%       options: [ .. ],
%       query(frame) { .. }
%     }
%   };
%
% Route tables wire actions by value ( `router.get( '/posts', mw, http(
% api.posts.browse ) )` through a getter that wraps the module in a
% pipeline ), so, like Koa, the recognizer goes by the convention, not by
% the route table : any object literal method named `query` whose first
% param is `frame` is an action. The `frame` carries the request :
% `frame.data`, `frame.options`, `frame.file`.
%
% The parser turns an object literal method into a lambda argument of the
% `dictify` call, with the method name prepended as param 0, so `frame` is
% param 1.
%
% Verb : `unknown`. Url : `{?}`, the route table is not joined yet.

:- dynamic kb_param_has_name/2.
:- dynamic kb_param_i_of_callable/3.
:- dynamic kb_arg_i_for_call/3.
:- dynamic kb_call_resolved/2.

% -----------------------------------------------------------------------------
% endpoints_http_ghost( Handler, Frame )

endpoints_http_ghost(Handler, Frame) :-
    kb_param_has_name(Frame, 'frame'),
    kb_param_i_of_callable(Frame, 1, Handler),
    kb_param_i_of_callable(Name, 0, Handler),
    kb_param_has_name(Name, 'query'),
    kb_arg_i_for_call(Handler, _, Dict),
    kb_call_resolved(Dict, 'dictify').

% -----------------------------------------------------------------------------
% endpoints_user_input_ghost( Frame )

endpoints_user_input_ghost(Frame) :- endpoints_http_ghost(_, Frame).
