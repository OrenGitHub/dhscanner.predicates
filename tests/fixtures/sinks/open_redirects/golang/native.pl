% fixture : sinks/open_redirects/golang/native.pl

% http.Redirect( ctx.Resp, ctx.Req, location, status )      ( pkg/web/context.go )
kb_call_resolved(startloc_136_2_endloc_136_50_web_slash_context_dot_go, 'net/http.Redirect').
kb_arg_i_for_call(startloc_136_16_endloc_136_24_web_slash_context_dot_go, 0, startloc_136_2_endloc_136_50_web_slash_context_dot_go).
kb_arg_i_for_call(startloc_136_26_endloc_136_33_web_slash_context_dot_go, 1, startloc_136_2_endloc_136_50_web_slash_context_dot_go).
kb_arg_i_for_call(startloc_136_35_endloc_136_43_web_slash_context_dot_go, 2, startloc_136_2_endloc_136_50_web_slash_context_dot_go).

% http.Error( w, msg, code ) : not a redirect
kb_call_resolved(startloc_40_2_endloc_40_30_api_slash_login_dot_go, 'net/http.Error').
kb_arg_i_for_call(startloc_40_13_endloc_40_16_api_slash_login_dot_go, 1, startloc_40_2_endloc_40_30_api_slash_login_dot_go).

must(sinks_open_redirect_golang(startloc_136_2_endloc_136_50_web_slash_context_dot_go)).
must(sinks_open_redirect(startloc_136_2_endloc_136_50_web_slash_context_dot_go)).
must(sinks_open_redirect_url_arg_golang(startloc_136_2_endloc_136_50_web_slash_context_dot_go, startloc_136_35_endloc_136_43_web_slash_context_dot_go)).
must(sinks_url_arg(startloc_136_2_endloc_136_50_web_slash_context_dot_go, startloc_136_35_endloc_136_43_web_slash_context_dot_go)).

% the request passed beside the url is not the url
must_not(sinks_open_redirect_url_arg_golang(startloc_136_2_endloc_136_50_web_slash_context_dot_go, startloc_136_26_endloc_136_33_web_slash_context_dot_go)).
must_not(sinks_open_redirect_golang(startloc_40_2_endloc_40_30_api_slash_login_dot_go)).
