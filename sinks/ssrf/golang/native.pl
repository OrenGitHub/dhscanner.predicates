:- style_check(-singleton).

% -----------------------------------------------------------------------------
% sinks_http_request_golang( Call ) / sinks_ssrf_url_arg_golang( Call, Arg )
%
% Go outgoing requests ( CWE-918 ), each with the arg that holds its url :
%
%   http.Get( url )                                   'net/http.Get'                    arg 0
%   http.NewRequest( "GET", url, body )               'net/http.NewRequest'             arg 1
%   http.NewRequestWithContext( ctx, "GET", url, b )  'net/http.NewRequestWithContext'  arg 2
%
% A request a handler builds is sent ( `client.Do( req )` ), and the url
% chosen when it is built is where it goes. The request context passed as
% `ctx` is the user input itself in a handler : only the url arg counts
% ( `sinks_url_arg/2` ).
%
% No taint check here, dataflow is composed on top.
% -----------------------------------------------------------------------------

:- dynamic kb_call_resolved/2.
:- dynamic kb_arg_i_for_call/3.

sinks_http_request_golang(Call) :-
    sinks_ssrf_fqn_golang(Fqn, _),
    kb_call_resolved(Call, Fqn).

sinks_ssrf_url_arg_golang(Call, Arg) :-
    sinks_ssrf_fqn_golang(Fqn, Index),
    kb_call_resolved(Call, Fqn),
    kb_arg_i_for_call(Arg, Index, Call).

sinks_ssrf_fqn_golang('net/http.Get', 0).
sinks_ssrf_fqn_golang('net/http.NewRequest', 1).
sinks_ssrf_fqn_golang('net/http.NewRequestWithContext', 2).
