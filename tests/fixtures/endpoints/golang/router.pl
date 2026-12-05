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
