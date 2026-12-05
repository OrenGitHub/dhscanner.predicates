:- style_check(-singleton).

% -----------------------------------------------------------------------------
% Go router endpoint recognizers ( chi / gin style routers ).
%
% A route is a verb method called on a router, the path first and the
% handler last, after any middlewares :
%
%   r := router.New()
%   r.Group( "/users/{id}", func() {
%       r.Get( "", users.Show )                          // GET /users/{id}
%       r.Post( "/avatar", limit(), users.Avatar )  // POST /users/{id}/avatar
%   }, auth() )
%
% The handler is a function of a 1st party package passed by name
% ( `kb_field_read_of_1st_party_dir_name/3`, kbgen >= 2.11.0 ), or a
% lambda. Its param 0 is the request context ( `ctx`, `c`, `w` .. ) : the
% user input, as the request object of the other recognizers. The url is
% the path, after the paths of the `Group( path, func() { .. } )` calls the
% route sits in.
%
% The router is reached as the value a call returns ( `router.New()` ),
% an instance of a 1st party class, or an untyped param.
%
% Not covered : a router param typed with a class of another package
% ( `func routes( r *router.Mux )` : no method name fact for that call ),
% echo ( `endpoints/golang/echo.pl` : its handler is arg 1, not the last ),
% gorilla `HandleFunc( path, h ).Methods( .. )`, and a same file function
% passed by name.
% -----------------------------------------------------------------------------

:- dynamic kb_field_read_of_1st_party_dir_name/3.
:- dynamic kb_call_method_of_return_value/3.
:- dynamic kb_call_method_of_class/3.
:- dynamic kb_call_method_of_untyped_named_param/3.
:- dynamic kb_callable_source_body_length/2.
:- dynamic kb_func_def/4.
:- dynamic kb_called_from/2.
:- dynamic kb_const_string/2.

% -----------------------------------------------------------------------------
% endpoints_http_golang( Handler, Verb, Ctx, Url )

endpoints_http_golang(Handler, Verb, Ctx, Url) :-
    endpoints_route_call_golang(Route, Method),
    endpoints_verb_golang(Method, Verb),
    kb_arg_i_for_call(PathArg, 0, Route),
    kb_const_string(PathArg, Path),
    endpoints_last_arg_golang(Route, HandlerRef),
    endpoints_handler_golang(HandlerRef, Handler),
    kb_param_i_of_callable(Ctx, 0, Handler),
    endpoints_url_golang(Route, Path, Url).

endpoints_route_call_golang(Call, Method) :- kb_call_method_of_return_value(Call, Method, _).
endpoints_route_call_golang(Call, Method) :- kb_call_method_of_class(Call, Method, _).
endpoints_route_call_golang(Call, Method) :- kb_call_method_of_untyped_named_param(Call, Method, _).

endpoints_verb_golang('Get', get).
endpoints_verb_golang('GET', get).
endpoints_verb_golang('Post', post).
endpoints_verb_golang('POST', post).
endpoints_verb_golang('Put', put).
endpoints_verb_golang('PUT', put).
endpoints_verb_golang('Delete', delete).
endpoints_verb_golang('DELETE', delete).
endpoints_verb_golang('Patch', patch).
endpoints_verb_golang('PATCH', patch).

endpoints_last_arg_golang(Call, Arg) :-
    kb_arg_i_for_call(Arg, I, Call),
    J is I + 1,
    \+ kb_arg_i_for_call(_, J, Call).

endpoints_handler_golang(Ref, Func) :-
    kb_field_read_of_1st_party_dir_name(Ref, Name, Dir),
    kb_func_def(Func, Name, _, Dir).
endpoints_handler_golang(Lambda, Lambda) :-
    kb_callable_source_body_length(Lambda, _).

% the route's path after the paths of its enclosing groups, outermost first
endpoints_url_golang(Route, Path, Url) :-
    endpoints_group_prefix_golang(Route, Prefix),
    atom_concat(Prefix, Path, Url).

endpoints_group_prefix_golang(Call, Prefix) :-
    kb_called_from(Call, Lambda),
    kb_arg_i_for_call(Lambda, 1, Group),
    endpoints_route_call_golang(Group, 'Group'),
    kb_arg_i_for_call(GroupPathArg, 0, Group),
    kb_const_string(GroupPathArg, GroupPath),
    !,
    endpoints_group_prefix_golang(Group, Outer),
    atom_concat(Outer, GroupPath, Prefix).
endpoints_group_prefix_golang(_, '').

% -----------------------------------------------------------------------------
% endpoints_user_input_golang( Ctx )

endpoints_user_input_golang(Ctx) :- endpoints_http_golang(_, _, Ctx, _).
