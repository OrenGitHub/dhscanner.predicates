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
% an instance of a 1st party class, an untyped param, or any other value
% ( a struct field, a param typed with another package's interface ) :
%
%   r := hs.RouteRegister
%   r.Get( "/logout", hs.Logout )                                  // GET /logout
%   r.Group( "/api", func( apiRoute routing.RouteRegister ) {
%       apiRoute.Post( "/user/stars", routing.Wrap( hs.Star ) )   // POST /api/user/stars
%   } )
%
% The handler may also be a method value ( `hs.Logout` : the method of
% that name whose receiver has the same resolved type as `hs` ), wrapped
% or not in a one arg adapter call ( `routing.Wrap( hs.Star )` ). A
% method's user input is its 1st param after the receiver. `Any` routes
% every verb ( verb `unknown` ).
%
% Or a method value off a value typed with a 1st party package's type
% ( `r.Get( "/files/:id", hs.Files.Handler )`, `Files *cache.Server` :
% kbgen >= 2.15.0 names the type and its package's directory ) : the method
% of that name of that type, in any of its files.
%
%   kb_field_read_of_1st_party_dir_type( Ref, 'Handler', 'Server', 'cache' )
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
:- dynamic kb_call_method_of_value/3.
:- dynamic kb_field_read_of_value/3.
:- dynamic kb_method_has_name/2.
:- dynamic kb_param_has_name/2.
:- dynamic kb_param_has_resolved_type/2.
:- dynamic kb_field_read_of_1st_party_dir_type/4.
:- dynamic kb_class_defined_in_dir/2.
:- dynamic kb_method_of_class/2.

% -----------------------------------------------------------------------------
% endpoints_http_golang( Handler, Verb, Ctx, Url )

endpoints_http_golang(Handler, Verb, Ctx, Url) :-
    endpoints_route_call_golang(Route, Method),
    endpoints_verb_golang(Method, Verb),
    kb_arg_i_for_call(PathArg, 0, Route),
    kb_const_string(PathArg, Path),
    endpoints_last_arg_golang(Route, LastArg),
    endpoints_unwrapped_golang(LastArg, HandlerRef),
    endpoints_handler_golang(HandlerRef, Handler),
    endpoints_ctx_golang(Handler, Ctx),
    endpoints_url_golang(Route, Path, Url).

endpoints_route_call_golang(Call, Method) :- kb_call_method_of_return_value(Call, Method, _).
endpoints_route_call_golang(Call, Method) :- kb_call_method_of_class(Call, Method, _).
endpoints_route_call_golang(Call, Method) :- kb_call_method_of_untyped_named_param(Call, Method, _).
endpoints_route_call_golang(Call, Method) :- kb_call_method_of_value(Call, Method, _).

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
endpoints_verb_golang('Any', unknown).

endpoints_last_arg_golang(Call, Arg) :-
    kb_arg_i_for_call(Arg, I, Call),
    J is I + 1,
    \+ kb_arg_i_for_call(_, J, Call).

endpoints_handler_golang(Ref, Func) :-
    kb_field_read_of_1st_party_dir_name(Ref, Name, Dir),
    kb_func_def(Func, Name, _, Dir).
endpoints_handler_golang(Lambda, Lambda) :-
    kb_callable_source_body_length(Lambda, _).
endpoints_handler_golang(Ref, Method) :-
    kb_field_read_of_value(Ref, Name, Value),
    kb_param_has_resolved_type(Value, Type),
    Type \== 'Unknown',
    kb_method_has_name(Method, Name),
    kb_param_i_of_callable(Receiver, 0, Method),
    kb_param_has_name(Receiver, self),
    kb_param_has_resolved_type(Receiver, Type).
endpoints_handler_golang(Ref, Method) :-
    kb_field_read_of_1st_party_dir_type(Ref, Name, TypeName, Dir),
    kb_method_has_name(Method, Name),
    kb_method_of_class(Method, Class),
    kb_class_def(Class, TypeName, _),
    kb_class_defined_in_dir(Class, Dir).

% the handler ref itself, or the one arg of an adapter call around it
% ( `routing.Wrap( hs.Star )` )
endpoints_unwrapped_golang(Arg, Arg).
endpoints_unwrapped_golang(Call, Inner) :-
    kb_arg_i_for_call(Inner, 0, Call),
    \+ kb_arg_i_for_call(_, 1, Call).

% the request context : param 0, or param 1 after a method's receiver
endpoints_ctx_golang(Handler, Ctx) :-
    kb_param_i_of_callable(Ctx0, 0, Handler),
    (   kb_param_has_name(Ctx0, self)
    ->  kb_param_i_of_callable(Ctx, 1, Handler)
    ;   Ctx = Ctx0
    ).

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
