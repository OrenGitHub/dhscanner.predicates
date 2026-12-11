:- style_check(-singleton).

% -----------------------------------------------------------------------------
% NestJS ( @nestjs/common ) HTTP endpoint recognizers.
%
% NestJS routing lives in decorators, like spring's annotations : a
% controller class carries `@Controller( 'prefix' )`, a handler method
% carries `@Get( 'path' )` / `@Post( .. )` / .., and a handler param that
% nest binds from the request carries `@Body()` / `@Query()` / `@Param()`
% / .. . The parser keeps a decorator as an annotation, lowered as a call
% at its own location, so its fqn comes from `kb_call_resolved/2` ( the
% import `import { Post } from '@nestjs/common'` makes it
% `@nestjs/common.Post` ) and its args from `kb_arg_i_for_call/3`.
%
%   @Controller( { path: 'orders', version: '2' } )
%   export class OrdersController {
%     @Post( '/archive' )
%     archive( @Body() dto: ArchiveDto ) { .. }    <-- post /orders/archive , dto is user input
%   }
%
% Url : the controller prefix joined with the method path ( see
% `endpoints_join_paths_nestjs/3` ). The global prefix
% ( `app.setGlobalPrefix` ) and the version segment are not part of it.

:- dynamic kb_callable_has_annotation/2.
:- dynamic kb_class_has_annotation/2.
:- dynamic kb_method_of_class/2.
:- dynamic kb_param_has_annotation/2.
:- dynamic kb_param_i_of_callable/3.
:- dynamic kb_arg_i_for_call/3.
:- dynamic kb_call_resolved/2.
:- dynamic kb_const_string/2.

% -----------------------------------------------------------------------------
% endpoints_http_nestjs( Handler, Verb, Url, Mapping )
%
% `Handler` is a method decorated with the route decorator `Mapping`.
% `Verb` is get / post / put / delete / patch / options / head, or
% `unknown` for `@All()`.

endpoints_http_nestjs(Handler, Verb, Url, Mapping) :-
    kb_callable_has_annotation(Handler, Mapping),
    kb_call_resolved(Mapping, Fqn),
    endpoints_route_verb_nestjs(Fqn, Verb),
    endpoints_controller_prefix_nestjs(Handler, Prefix),
    endpoints_decorator_path_nestjs(Mapping, Path),
    endpoints_join_paths_nestjs(Prefix, Path, Url).

endpoints_route_verb_nestjs('@nestjs/common.Get', get).
endpoints_route_verb_nestjs('@nestjs/common.Post', post).
endpoints_route_verb_nestjs('@nestjs/common.Put', put).
endpoints_route_verb_nestjs('@nestjs/common.Delete', delete).
endpoints_route_verb_nestjs('@nestjs/common.Patch', patch).
endpoints_route_verb_nestjs('@nestjs/common.Options', options).
endpoints_route_verb_nestjs('@nestjs/common.Head', head).
endpoints_route_verb_nestjs('@nestjs/common.All', unknown).

% -----------------------------------------------------------------------------
% endpoints_controller_prefix_nestjs( Handler, Prefix )
%
% The path of the `@Controller` on the handler's hosting class, or ''
% when it declares none.

endpoints_controller_prefix_nestjs(Handler, Prefix) :-
    kb_method_of_class(Handler, Class),
    kb_class_has_annotation(Class, Controller),
    kb_call_resolved(Controller, '@nestjs/common.Controller'),
    endpoints_decorator_path_nestjs(Controller, Prefix),
    !.
endpoints_controller_prefix_nestjs(_, '').

% -----------------------------------------------------------------------------
% endpoints_decorator_path_nestjs( Decorator, Path )
%
%   @Get()                                  --> ''
%   @Get( 'x' )                             --> 'x'
%   @Controller( { path: 'x', .. } )        --> 'x'
%   anything else ( constants, arrays .. )  --> '{?}'
%
% An object literal arg is a `dictify` call over `<dhscanner-instrumentation>[kv]`
% pairs : key = pair arg 0, value = pair arg 1.

endpoints_decorator_path_nestjs(Decorator, '') :-
    \+ kb_arg_i_for_call(_, 0, Decorator),
    !.
endpoints_decorator_path_nestjs(Decorator, Path) :-
    kb_arg_i_for_call(Arg, 0, Decorator),
    kb_const_string(Arg, Path),
    !.
endpoints_decorator_path_nestjs(Decorator, Path) :-
    kb_arg_i_for_call(Dict, 0, Decorator),
    kb_call_resolved(Dict, 'dictify'),
    kb_arg_i_for_call(Pair, _, Dict),
    kb_call_resolved(Pair, '<dhscanner-instrumentation>[kv]'),
    kb_arg_i_for_call(Key, 0, Pair),
    kb_const_string(Key, path),
    kb_arg_i_for_call(Value, 1, Pair),
    kb_const_string(Value, Path),
    !.
endpoints_decorator_path_nestjs(Decorator, '') :-
    kb_arg_i_for_call(Dict, 0, Decorator),
    kb_call_resolved(Dict, 'dictify'),
    !.
endpoints_decorator_path_nestjs(_, '{?}').

% -----------------------------------------------------------------------------
% endpoints_join_paths_nestjs( Prefix, Path, Url )
%
% The non empty segments, each after one '/', nothing taken apart ( a path
% written with its own '/' keeps it : 'orders' + '/x' --> /orders//x ) :
%   ''       + ''       --> /
%   'orders' + ''       --> /orders
%   ''       + 'x'      --> /x
%   'orders' + 'x'      --> /orders/x

endpoints_join_paths_nestjs('', '', '/') :- !.
endpoints_join_paths_nestjs(Prefix, '', Url) :- !, atomic_list_concat(['', Prefix], '/', Url).
endpoints_join_paths_nestjs('', Path, Url) :- !, atomic_list_concat(['', Path], '/', Url).
endpoints_join_paths_nestjs(Prefix, Path, Url) :- atomic_list_concat(['', Prefix, Path], '/', Url).

% -----------------------------------------------------------------------------
% endpoints_user_input_nestjs( Param )
%
% A param of a nest handler that nest binds from the request :
%
%   @Post( 'x' )
%   archive( @Body() dto: ArchiveDto, @Query( 'id' ) id: string, @CurrentUser() user ) { .. }
%
% `dto` and `id` are user input. `user` comes from an app-defined param
% decorator ( usually the authenticated session ), so it is not.

endpoints_user_input_nestjs(Param) :-
    kb_param_has_annotation(Param, Decorator),
    kb_call_resolved(Decorator, Fqn),
    endpoints_user_input_decorator_nestjs(Fqn),
    kb_param_i_of_callable(Param, _, Handler),
    once(endpoints_http_nestjs(Handler, _, _, _)).

endpoints_user_input_decorator_nestjs('@nestjs/common.Body').
endpoints_user_input_decorator_nestjs('@nestjs/common.Query').
endpoints_user_input_decorator_nestjs('@nestjs/common.Param').
endpoints_user_input_decorator_nestjs('@nestjs/common.Headers').
endpoints_user_input_decorator_nestjs('@nestjs/common.Req').
endpoints_user_input_decorator_nestjs('@nestjs/common.Request').
endpoints_user_input_decorator_nestjs('@nestjs/common.UploadedFile').
endpoints_user_input_decorator_nestjs('@nestjs/common.UploadedFiles').
