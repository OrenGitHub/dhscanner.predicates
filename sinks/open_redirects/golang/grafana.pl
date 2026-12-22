:- style_check(-singleton).

% -----------------------------------------------------------------------------
% sinks_open_redirect_grafana( Call ) / sinks_open_redirect_url_arg_grafana( Call, Arg )
%
% Grafana's web layer ( its own packages ) wraps `net/http.Redirect` :
%
%   c.Redirect( url, 307 )            the request context's method   url = arg 0
%   return response.Redirect( url )   a handler's return value       url = arg 0
%
% `c` is a `*contextmodel.ReqContext`, which embeds `*web.Context` : its
% `Redirect` calls `http.Redirect`. A handler returns `response.Redirect( url )`,
% a `RedirectResponse` that `routing.Wrap` writes with `c.Redirect` once the
% handler returns. Both are 1st party code, named by the type and its package
% dir ( `kb_call_method_of_1st_party_dir_name/4` ) or the function and its
% package dir ( `kb_call_1st_party_func_defined_in_dir/3` ), relative to the
% scanned dir : the repo, or its `pkg/`.
%
% No taint check here, dataflow is composed on top.
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_1st_party_dir_name/4.
:- dynamic kb_call_1st_party_func_defined_in_dir/3.
:- dynamic kb_arg_i_for_call/3.

sinks_open_redirect_grafana(Call) :-
    sinks_open_redirect_url_arg_grafana(Call, _).

sinks_open_redirect_url_arg_grafana(Call, Arg) :-
    sinks_open_redirect_method_grafana(Type, Dir),
    kb_call_method_of_1st_party_dir_name(Call, 'Redirect', Type, Dir),
    kb_arg_i_for_call(Arg, 0, Call).
sinks_open_redirect_url_arg_grafana(Call, Arg) :-
    sinks_open_redirect_func_dir_grafana(Dir),
    kb_call_1st_party_func_defined_in_dir(Call, 'Redirect', Dir),
    kb_arg_i_for_call(Arg, 0, Call).

sinks_open_redirect_method_grafana('ReqContext', 'services/contexthandler/model').
sinks_open_redirect_method_grafana('ReqContext', 'pkg/services/contexthandler/model').
sinks_open_redirect_method_grafana('Context', 'web').
sinks_open_redirect_method_grafana('Context', 'pkg/web').

sinks_open_redirect_func_dir_grafana('api/response').
sinks_open_redirect_func_dir_grafana('pkg/api/response').
