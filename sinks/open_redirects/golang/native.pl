:- style_check(-singleton).

% -----------------------------------------------------------------------------
% sinks_open_redirect_golang( Call ) / sinks_open_redirect_url_arg_golang( Call, Arg )
%
% Go redirects ( CWE-601 ) :
%
%   http.Redirect( w, r, url, http.StatusFound )   'net/http.Redirect'   url = arg 2
%
% The request `r` is passed to the very call, and it is the user input
% itself : only a value that reaches the url arg chooses where the
% browser goes ( `sinks_url_arg/2` ).
%
% A framework's own wrappers are in their own files ( `grafana.pl` ).
%
% No taint check here, dataflow is composed on top.
% -----------------------------------------------------------------------------

:- dynamic kb_call_resolved/2.
:- dynamic kb_arg_i_for_call/3.

sinks_open_redirect_golang(Call) :-
    sinks_open_redirect_url_arg_golang(Call, _).

sinks_open_redirect_url_arg_golang(Call, Arg) :-
    sinks_open_redirect_fqn_golang(Fqn, Index),
    kb_call_resolved(Call, Fqn),
    kb_arg_i_for_call(Arg, Index, Call).

sinks_open_redirect_fqn_golang('net/http.Redirect', 2).
