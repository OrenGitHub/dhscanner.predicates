:- style_check(-singleton).

% -----------------------------------------------------------------------------
% Node outbound http sinks : the `fetch` global, `node-fetch`, `undici`,
% `got`, `axios`, `request`, `superagent`, `@tryghost/request` and the
% `http` / `https` modules. The url is arg 0 ( an axios / got options
% object there carries it too ) .
% -----------------------------------------------------------------------------

sinks_ssrf_nodejs_fetch(Call) :-
    kb_call_resolved(Call, 'nodejs.fetch').

sinks_ssrf_nodejs_fetch(Call) :-
    nodejs_http_client_fqn(Fqn),
    kb_call_resolved(Call, Fqn).

sinks_ssrf_url_arg_nodejs(Call, Arg) :-
    sinks_ssrf_nodejs_fetch(Call),
    kb_arg_i_for_call(Arg, 0, Call).

nodejs_http_client_fqn('node-fetch').
nodejs_http_client_fqn('node-fetch.fetch').
nodejs_http_client_fqn('node-fetch.default').
nodejs_http_client_fqn('undici.fetch').
nodejs_http_client_fqn('undici.request').
nodejs_http_client_fqn('got').
nodejs_http_client_fqn('got.default').
nodejs_http_client_fqn('axios').
nodejs_http_client_fqn('axios.default').
nodejs_http_client_fqn('request').
nodejs_http_client_fqn('@tryghost/request').
nodejs_http_client_fqn('http.request').
nodejs_http_client_fqn('http.get').
nodejs_http_client_fqn('https.request').
nodejs_http_client_fqn('https.get').
nodejs_http_client_fqn(Fqn) :-
    nodejs_http_client_module(M), nodejs_http_method(F), atomic_list_concat([M, F], '.', Fqn).

nodejs_http_client_module('got').
nodejs_http_client_module('axios').
nodejs_http_client_module('request').
nodejs_http_client_module('superagent').

nodejs_http_method(get).
nodejs_http_method(post).
nodejs_http_method(put).
nodejs_http_method(patch).
nodejs_http_method(delete).
nodejs_http_method(head).
nodejs_http_method(request).
nodejs_http_method(stream).
