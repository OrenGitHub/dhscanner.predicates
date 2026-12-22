% fixture : endpoints/golang/router.pl

% routes/routes.go
%
% r := router.New()                                         ( :3, the router )
% r.Group( "/users/{id}", func() {                           ( :4 )
%     r.Get( "", users.Show )                                ( :5 )  GET /users/{id}
%     r.Post( "/avatar", limit(), users.Avatar )            ( :6 )  POST /users/{id}/avatar
% }, auth() )
% r.Delete( "/ping", func( ctx *Context ) { .. } )           ( :8 )  DELETE /ping , a lambda
% r.Get( "/x", users.Missing )                               ( :9 )  no such function
% r.Use( "/static", users.Show )                             ( :10 ) not a verb
%
% users/users.go : func Show( ctx *Context ) , func Avatar( ctx *Context )

% the group
kb_call_method_of_return_value(startloc_4_2_endloc_7_12_routes_slash_routes_dot_go, 'Group', startloc_3_7_endloc_3_22_routes_slash_routes_dot_go).
kb_arg_i_for_call(startloc_4_10_endloc_4_22_routes_slash_routes_dot_go, 0, startloc_4_2_endloc_7_12_routes_slash_routes_dot_go).
kb_const_string(startloc_4_10_endloc_4_22_routes_slash_routes_dot_go, '/users/{id}').
kb_arg_i_for_call(startloc_4_24_endloc_7_3_routes_slash_routes_dot_go, 1, startloc_4_2_endloc_7_12_routes_slash_routes_dot_go).
kb_callable_source_body_length(startloc_4_24_endloc_7_3_routes_slash_routes_dot_go, 2).
kb_arg_i_for_call(startloc_7_5_endloc_7_11_routes_slash_routes_dot_go, 2, startloc_4_2_endloc_7_12_routes_slash_routes_dot_go).

% r.Get( "", users.Show )
kb_call_method_of_return_value(startloc_5_3_endloc_5_26_routes_slash_routes_dot_go, 'Get', startloc_3_7_endloc_3_22_routes_slash_routes_dot_go).
kb_called_from(startloc_5_3_endloc_5_26_routes_slash_routes_dot_go, startloc_4_24_endloc_7_3_routes_slash_routes_dot_go).
kb_arg_i_for_call(startloc_5_9_endloc_5_11_routes_slash_routes_dot_go, 0, startloc_5_3_endloc_5_26_routes_slash_routes_dot_go).
kb_const_string(startloc_5_9_endloc_5_11_routes_slash_routes_dot_go, '').
kb_arg_i_for_call(startloc_5_13_endloc_5_25_routes_slash_routes_dot_go, 1, startloc_5_3_endloc_5_26_routes_slash_routes_dot_go).
kb_field_read_of_1st_party_dir_name(startloc_5_13_endloc_5_25_routes_slash_routes_dot_go, 'Show', 'users').

% r.Post( "/avatar", limit(), users.Avatar )
kb_call_method_of_return_value(startloc_6_3_endloc_6_52_routes_slash_routes_dot_go, 'Post', startloc_3_7_endloc_3_22_routes_slash_routes_dot_go).
kb_called_from(startloc_6_3_endloc_6_52_routes_slash_routes_dot_go, startloc_4_24_endloc_7_3_routes_slash_routes_dot_go).
kb_arg_i_for_call(startloc_6_10_endloc_6_19_routes_slash_routes_dot_go, 0, startloc_6_3_endloc_6_52_routes_slash_routes_dot_go).
kb_const_string(startloc_6_10_endloc_6_19_routes_slash_routes_dot_go, '/avatar').
kb_arg_i_for_call(startloc_6_21_endloc_6_35_routes_slash_routes_dot_go, 1, startloc_6_3_endloc_6_52_routes_slash_routes_dot_go).
kb_arg_i_for_call(startloc_6_37_endloc_6_51_routes_slash_routes_dot_go, 2, startloc_6_3_endloc_6_52_routes_slash_routes_dot_go).
kb_field_read_of_1st_party_dir_name(startloc_6_37_endloc_6_51_routes_slash_routes_dot_go, 'Avatar', 'users').

% r.Delete( "/ping", func( ctx *Context ) { .. } )
kb_call_method_of_return_value(startloc_8_2_endloc_8_50_routes_slash_routes_dot_go, 'Delete', startloc_3_7_endloc_3_22_routes_slash_routes_dot_go).
kb_arg_i_for_call(startloc_8_11_endloc_8_18_routes_slash_routes_dot_go, 0, startloc_8_2_endloc_8_50_routes_slash_routes_dot_go).
kb_const_string(startloc_8_11_endloc_8_18_routes_slash_routes_dot_go, '/ping').
kb_arg_i_for_call(startloc_8_20_endloc_8_49_routes_slash_routes_dot_go, 1, startloc_8_2_endloc_8_50_routes_slash_routes_dot_go).
kb_callable_source_body_length(startloc_8_20_endloc_8_49_routes_slash_routes_dot_go, 1).
kb_param_i_of_callable(startloc_8_26_endloc_8_29_routes_slash_routes_dot_go, 0, startloc_8_20_endloc_8_49_routes_slash_routes_dot_go).

% r.Get( "/x", users.Missing )
kb_call_method_of_return_value(startloc_9_2_endloc_9_28_routes_slash_routes_dot_go, 'Get', startloc_3_7_endloc_3_22_routes_slash_routes_dot_go).
kb_arg_i_for_call(startloc_9_8_endloc_9_12_routes_slash_routes_dot_go, 0, startloc_9_2_endloc_9_28_routes_slash_routes_dot_go).
kb_const_string(startloc_9_8_endloc_9_12_routes_slash_routes_dot_go, '/x').
kb_arg_i_for_call(startloc_9_14_endloc_9_27_routes_slash_routes_dot_go, 1, startloc_9_2_endloc_9_28_routes_slash_routes_dot_go).
kb_field_read_of_1st_party_dir_name(startloc_9_14_endloc_9_27_routes_slash_routes_dot_go, 'Missing', 'users').

% r.Use( "/static", users.Show )
kb_call_method_of_return_value(startloc_10_2_endloc_10_31_routes_slash_routes_dot_go, 'Use', startloc_3_7_endloc_3_22_routes_slash_routes_dot_go).
kb_arg_i_for_call(startloc_10_8_endloc_10_17_routes_slash_routes_dot_go, 0, startloc_10_2_endloc_10_31_routes_slash_routes_dot_go).
kb_const_string(startloc_10_8_endloc_10_17_routes_slash_routes_dot_go, '/static').
kb_arg_i_for_call(startloc_10_19_endloc_10_30_routes_slash_routes_dot_go, 1, startloc_10_2_endloc_10_31_routes_slash_routes_dot_go).
kb_field_read_of_1st_party_dir_name(startloc_10_19_endloc_10_30_routes_slash_routes_dot_go, 'Show', 'users').

% users/users.go
kb_func_def(startloc_3_6_endloc_3_10_users_slash_users_dot_go, 'Show', 'users/users.go', 'users').
kb_param_i_of_callable(startloc_3_11_endloc_3_14_users_slash_users_dot_go, 0, startloc_3_6_endloc_3_10_users_slash_users_dot_go).
kb_func_def(startloc_7_6_endloc_7_12_users_slash_users_dot_go, 'Avatar', 'users/users.go', 'users').
kb_param_i_of_callable(startloc_7_13_endloc_7_16_users_slash_users_dot_go, 0, startloc_7_6_endloc_7_12_users_slash_users_dot_go).

must(endpoints_http_golang(startloc_3_6_endloc_3_10_users_slash_users_dot_go, get, startloc_3_11_endloc_3_14_users_slash_users_dot_go, '/users/{id}')).
must(endpoints_http_golang(startloc_7_6_endloc_7_12_users_slash_users_dot_go, post, startloc_7_13_endloc_7_16_users_slash_users_dot_go, '/users/{id}/avatar')).
must(endpoints_http_golang(startloc_8_20_endloc_8_49_routes_slash_routes_dot_go, delete, startloc_8_26_endloc_8_29_routes_slash_routes_dot_go, '/ping')).
must(endpoints_user_input_golang(startloc_7_13_endloc_7_16_users_slash_users_dot_go)).
must(endpoints_http(startloc_7_6_endloc_7_12_users_slash_users_dot_go, post, startloc_7_13_endloc_7_16_users_slash_users_dot_go, '/users/{id}/avatar')).

% the group's own lambda is no handler ( Group is not a verb )
must_not(endpoints_http_golang(startloc_4_24_endloc_7_3_routes_slash_routes_dot_go, _, _, _)).
% middleware arg is not the handler
must_not(endpoints_http_golang(startloc_6_21_endloc_6_35_routes_slash_routes_dot_go, _, _, _)).
% Use is not a verb : Show is only a GET handler
must_not(endpoints_http_golang(startloc_3_6_endloc_3_10_users_slash_users_dot_go, _, _, '/static')).
% no function of that name
must_not(endpoints_http_golang(_, get, _, '/x')).

% func (hs *HTTPServer) registerRoutes() {           ( pkg/api/api.go )
%     r := hs.RouteRegister
%     r.Get("/logout", hs.Logout)
%     r.Group("/api", func(apiRoute routing.RouteRegister) {
%         apiRoute.Post("/stars", routing.Wrap(hs.Star))
%         apiRoute.Any("/proxy/*", hs.Proxy)
%         apiRoute.Get("/other", other.Logout)        // a value of another type
%     })
% }
% func (hs *HTTPServer) Logout(c *contextmodel.ReqContext) { .. }
% func (hs *HTTPServer) Star(c *contextmodel.ReqContext) response.Response { .. }
% func (hs *HTTPServer) Proxy(c *contextmodel.ReqContext) { .. }
kb_param_i_of_callable(startloc_65_7_endloc_65_9_api_slash_api_dot_go, 0, startloc_65_23_endloc_65_37_api_slash_api_dot_go).
kb_param_has_name(startloc_65_7_endloc_65_9_api_slash_api_dot_go, self).
kb_param_has_resolved_type(startloc_65_7_endloc_65_9_api_slash_api_dot_go, '<1st-party-class>[HTTPServer]').
kb_param_has_resolved_type(startloc_66_2_endloc_66_7_api_slash_api_dot_go, '<1st-party-class>[Other]').

kb_call_method_of_value(startloc_84_2_endloc_84_29_api_slash_api_dot_go, 'Get', startloc_81_2_endloc_81_3_api_slash_api_dot_go).
kb_arg_i_for_call(startloc_84_8_endloc_84_17_api_slash_api_dot_go, 0, startloc_84_2_endloc_84_29_api_slash_api_dot_go).
kb_const_string(startloc_84_8_endloc_84_17_api_slash_api_dot_go, '/logout').
kb_arg_i_for_call(startloc_84_19_endloc_84_28_api_slash_api_dot_go, 1, startloc_84_2_endloc_84_29_api_slash_api_dot_go).
kb_field_read_of_value(startloc_84_19_endloc_84_28_api_slash_api_dot_go, 'Logout', startloc_65_7_endloc_65_9_api_slash_api_dot_go).

kb_call_method_of_value(startloc_86_2_endloc_92_4_api_slash_api_dot_go, 'Group', startloc_81_2_endloc_81_3_api_slash_api_dot_go).
kb_arg_i_for_call(startloc_86_10_endloc_86_15_api_slash_api_dot_go, 0, startloc_86_2_endloc_92_4_api_slash_api_dot_go).
kb_const_string(startloc_86_10_endloc_86_15_api_slash_api_dot_go, '/api').
kb_arg_i_for_call(startloc_86_17_endloc_86_21_api_slash_api_dot_go, 1, startloc_86_2_endloc_92_4_api_slash_api_dot_go).

kb_call_method_of_value(startloc_87_3_endloc_87_50_api_slash_api_dot_go, 'Post', startloc_86_22_endloc_86_30_api_slash_api_dot_go).
kb_called_from(startloc_87_3_endloc_87_50_api_slash_api_dot_go, startloc_86_17_endloc_86_21_api_slash_api_dot_go).
kb_arg_i_for_call(startloc_87_17_endloc_87_25_api_slash_api_dot_go, 0, startloc_87_3_endloc_87_50_api_slash_api_dot_go).
kb_const_string(startloc_87_17_endloc_87_25_api_slash_api_dot_go, '/stars').
kb_arg_i_for_call(startloc_87_27_endloc_87_49_api_slash_api_dot_go, 1, startloc_87_3_endloc_87_50_api_slash_api_dot_go).
kb_arg_i_for_call(startloc_87_40_endloc_87_48_api_slash_api_dot_go, 0, startloc_87_27_endloc_87_49_api_slash_api_dot_go).
kb_field_read_of_value(startloc_87_40_endloc_87_48_api_slash_api_dot_go, 'Star', startloc_65_7_endloc_65_9_api_slash_api_dot_go).

kb_call_method_of_value(startloc_88_3_endloc_88_40_api_slash_api_dot_go, 'Any', startloc_86_22_endloc_86_30_api_slash_api_dot_go).
kb_called_from(startloc_88_3_endloc_88_40_api_slash_api_dot_go, startloc_86_17_endloc_86_21_api_slash_api_dot_go).
kb_arg_i_for_call(startloc_88_16_endloc_88_26_api_slash_api_dot_go, 0, startloc_88_3_endloc_88_40_api_slash_api_dot_go).
kb_const_string(startloc_88_16_endloc_88_26_api_slash_api_dot_go, '/proxy/*').
kb_arg_i_for_call(startloc_88_28_endloc_88_39_api_slash_api_dot_go, 1, startloc_88_3_endloc_88_40_api_slash_api_dot_go).
kb_field_read_of_value(startloc_88_28_endloc_88_39_api_slash_api_dot_go, 'Proxy', startloc_65_7_endloc_65_9_api_slash_api_dot_go).

kb_call_method_of_value(startloc_89_3_endloc_89_40_api_slash_api_dot_go, 'Get', startloc_86_22_endloc_86_30_api_slash_api_dot_go).
kb_called_from(startloc_89_3_endloc_89_40_api_slash_api_dot_go, startloc_86_17_endloc_86_21_api_slash_api_dot_go).
kb_arg_i_for_call(startloc_89_16_endloc_89_24_api_slash_api_dot_go, 0, startloc_89_3_endloc_89_40_api_slash_api_dot_go).
kb_const_string(startloc_89_16_endloc_89_24_api_slash_api_dot_go, '/other').
kb_arg_i_for_call(startloc_89_26_endloc_89_38_api_slash_api_dot_go, 1, startloc_89_3_endloc_89_40_api_slash_api_dot_go).
kb_field_read_of_value(startloc_89_26_endloc_89_38_api_slash_api_dot_go, 'Logout', startloc_66_2_endloc_66_7_api_slash_api_dot_go).

kb_method_has_name(startloc_294_23_endloc_294_29_api_slash_login_dot_go, 'Logout').
kb_param_i_of_callable(startloc_294_7_endloc_294_9_api_slash_login_dot_go, 0, startloc_294_23_endloc_294_29_api_slash_login_dot_go).
kb_param_has_name(startloc_294_7_endloc_294_9_api_slash_login_dot_go, self).
kb_param_has_resolved_type(startloc_294_7_endloc_294_9_api_slash_login_dot_go, '<1st-party-class>[HTTPServer]').
kb_param_i_of_callable(startloc_294_30_endloc_294_31_api_slash_login_dot_go, 1, startloc_294_23_endloc_294_29_api_slash_login_dot_go).

kb_method_has_name(startloc_30_23_endloc_30_27_api_slash_stars_dot_go, 'Star').
kb_param_i_of_callable(startloc_30_7_endloc_30_9_api_slash_stars_dot_go, 0, startloc_30_23_endloc_30_27_api_slash_stars_dot_go).
kb_param_has_name(startloc_30_7_endloc_30_9_api_slash_stars_dot_go, self).
kb_param_has_resolved_type(startloc_30_7_endloc_30_9_api_slash_stars_dot_go, '<1st-party-class>[HTTPServer]').
kb_param_i_of_callable(startloc_30_28_endloc_30_29_api_slash_stars_dot_go, 1, startloc_30_23_endloc_30_27_api_slash_stars_dot_go).

kb_method_has_name(startloc_40_23_endloc_40_28_api_slash_proxy_dot_go, 'Proxy').
kb_param_i_of_callable(startloc_40_7_endloc_40_9_api_slash_proxy_dot_go, 0, startloc_40_23_endloc_40_28_api_slash_proxy_dot_go).
kb_param_has_name(startloc_40_7_endloc_40_9_api_slash_proxy_dot_go, self).
kb_param_has_resolved_type(startloc_40_7_endloc_40_9_api_slash_proxy_dot_go, '<1st-party-class>[HTTPServer]').
kb_param_i_of_callable(startloc_40_29_endloc_40_30_api_slash_proxy_dot_go, 1, startloc_40_23_endloc_40_28_api_slash_proxy_dot_go).

must(endpoints_http_golang(startloc_294_23_endloc_294_29_api_slash_login_dot_go, get, startloc_294_30_endloc_294_31_api_slash_login_dot_go, '/logout')).
must(endpoints_http_golang(startloc_30_23_endloc_30_27_api_slash_stars_dot_go, post, startloc_30_28_endloc_30_29_api_slash_stars_dot_go, '/api/stars')).
must(endpoints_http_golang(startloc_40_23_endloc_40_28_api_slash_proxy_dot_go, unknown, startloc_40_29_endloc_40_30_api_slash_proxy_dot_go, '/api/proxy/*')).
must_not(endpoints_http_golang(_, get, startloc_294_7_endloc_294_9_api_slash_login_dot_go, _)).
must_not(endpoints_http_golang(_, _, _, '/api/other')).

% r.Get( "/files/:id", hs.Files.Handler )            ( pkg/api/api.go :95 , Files *cache.Server )
% func ( s *Server ) Handler( ctx *Context ) { .. }  ( pkg/cache/server.go )
% func ( s *Server ) Handler( ctx *Context ) { .. }  ( pkg/other/server.go : same type name, other package )
kb_call_method_of_value(startloc_95_2_endloc_95_42_api_slash_api_dot_go, 'Get', startloc_81_2_endloc_81_3_api_slash_api_dot_go).
kb_arg_i_for_call(startloc_95_8_endloc_95_19_api_slash_api_dot_go, 0, startloc_95_2_endloc_95_42_api_slash_api_dot_go).
kb_const_string(startloc_95_8_endloc_95_19_api_slash_api_dot_go, '/files/:id').
kb_arg_i_for_call(startloc_95_21_endloc_95_41_api_slash_api_dot_go, 1, startloc_95_2_endloc_95_42_api_slash_api_dot_go).
kb_field_read_of_1st_party_dir_type(startloc_95_21_endloc_95_41_api_slash_api_dot_go, 'Handler', 'Server', 'pkg/cache').

kb_class_def(startloc_5_6_endloc_5_12_pkg_slash_cache_slash_server_dot_go, 'Server', 'pkg/cache/server.go').
kb_class_defined_in_dir(startloc_5_6_endloc_5_12_pkg_slash_cache_slash_server_dot_go, 'pkg/cache').
kb_method_of_class(startloc_9_20_endloc_9_27_pkg_slash_cache_slash_server_dot_go, startloc_5_6_endloc_5_12_pkg_slash_cache_slash_server_dot_go).
kb_method_has_name(startloc_9_20_endloc_9_27_pkg_slash_cache_slash_server_dot_go, 'Handler').
kb_param_i_of_callable(startloc_9_7_endloc_9_8_pkg_slash_cache_slash_server_dot_go, 0, startloc_9_20_endloc_9_27_pkg_slash_cache_slash_server_dot_go).
kb_param_has_name(startloc_9_7_endloc_9_8_pkg_slash_cache_slash_server_dot_go, self).
kb_param_i_of_callable(startloc_9_28_endloc_9_31_pkg_slash_cache_slash_server_dot_go, 1, startloc_9_20_endloc_9_27_pkg_slash_cache_slash_server_dot_go).

kb_class_def(startloc_5_6_endloc_5_12_pkg_slash_other_slash_server_dot_go, 'Server', 'pkg/other/server.go').
kb_class_defined_in_dir(startloc_5_6_endloc_5_12_pkg_slash_other_slash_server_dot_go, 'pkg/other').
kb_method_of_class(startloc_9_20_endloc_9_27_pkg_slash_other_slash_server_dot_go, startloc_5_6_endloc_5_12_pkg_slash_other_slash_server_dot_go).
kb_method_has_name(startloc_9_20_endloc_9_27_pkg_slash_other_slash_server_dot_go, 'Handler').

must(endpoints_http_golang(startloc_9_20_endloc_9_27_pkg_slash_cache_slash_server_dot_go, get, startloc_9_28_endloc_9_31_pkg_slash_cache_slash_server_dot_go, '/files/:id')).
% same type name in another package is not the handler
must_not(endpoints_http_golang(startloc_9_20_endloc_9_27_pkg_slash_other_slash_server_dot_go, _, _, _)).
