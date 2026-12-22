% fixture : sinks/open_redirects/golang/grafana.pl

% c.Redirect( redirectUrl, 307 )                            ( pkg/api/login.go )
kb_call_method_of_1st_party_dir_name(startloc_225_2_endloc_225_30_api_slash_login_dot_go, 'Redirect', 'ReqContext', 'services/contexthandler/model').
kb_arg_i_for_call(startloc_225_13_endloc_225_24_api_slash_login_dot_go, 0, startloc_225_2_endloc_225_30_api_slash_login_dot_go).
kb_arg_i_for_call(startloc_225_26_endloc_225_29_api_slash_login_dot_go, 1, startloc_225_2_endloc_225_30_api_slash_login_dot_go).

% return response.Redirect( sanitized )                     ( pkg/api/user_token.go )
kb_call_1st_party_func_defined_in_dir(startloc_94_10_endloc_94_38_api_slash_user_token_dot_go, 'Redirect', 'api/response').
kb_arg_i_for_call(startloc_94_28_endloc_94_37_api_slash_user_token_dot_go, 0, startloc_94_10_endloc_94_38_api_slash_user_token_dot_go).

% c.Query( "redirectTo" ) : not a redirect ; a Redirect of another package's type
kb_call_method_of_1st_party_dir_name(startloc_92_40_endloc_92_61_api_slash_user_token_dot_go, 'Query', 'ReqContext', 'services/contexthandler/model').
kb_call_method_of_1st_party_dir_name(startloc_50_2_endloc_50_20_api_slash_other_dot_go, 'Redirect', 'Client', 'services/oauth').

must(sinks_open_redirect_grafana(startloc_225_2_endloc_225_30_api_slash_login_dot_go)).
must(sinks_open_redirect(startloc_94_10_endloc_94_38_api_slash_user_token_dot_go)).
must(sinks_url_arg(startloc_225_2_endloc_225_30_api_slash_login_dot_go, startloc_225_13_endloc_225_24_api_slash_login_dot_go)).
must(sinks_url_arg(startloc_94_10_endloc_94_38_api_slash_user_token_dot_go, startloc_94_28_endloc_94_37_api_slash_user_token_dot_go)).

% the status code is not the url
must_not(sinks_url_arg(startloc_225_2_endloc_225_30_api_slash_login_dot_go, startloc_225_26_endloc_225_29_api_slash_login_dot_go)).
must_not(sinks_open_redirect_grafana(startloc_92_40_endloc_92_61_api_slash_user_token_dot_go)).
must_not(sinks_open_redirect_grafana(startloc_50_2_endloc_50_20_api_slash_other_dot_go)).
