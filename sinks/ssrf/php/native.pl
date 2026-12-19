:- style_check(-singleton).

:- dynamic kb_call_method_of_return_value/3.
:- dynamic kb_arg_i_for_call/3.

% -----------------------------------------------------------------------------
% sinks_ssrf_php( Call )
%
% Outgoing http requests from PHP : Guzzle and the Laravel `Http` facade.
%
% Guzzle, on a client built in place or a typed one ( `Client $client` ) :
%
%   ( new Client( .. ) )->get( url )     'GuzzleHttp.Client.__construct.get'
%   $client->post( url, .. )             'GuzzleHttp.Client.post'
%   $client->request( 'GET', url )       'GuzzleHttp.Client.request'
%   $client->{ $verb }( url, .. )        'GuzzleHttp.Client.<dhscanner-instrumentation>[dynamic-method]'
%
% A method name that is not a constant ( `->{ $verb }( .. )`, `->$m( .. )` )
% is the method `<dhscanner-instrumentation>[dynamic-method]` ( parsers
% >= 1.1.81 ), with the name expression as its last arg. Every Guzzle client
% method that takes a url sends a request, so any of them is the sink.
%
% Laravel, the facade directly or after the builders of its pending request :
%
%   Http::get( url )                         'Illuminate.Support.Facades.Http.get'
%   Http::withHeaders( .. )->post( url )     post on the return value of withHeaders
%   Http::timeout( 5 )->retry( 3 )->get( url )
%
% Not covered yet : a client of unknown type ( `Unknown.get` ), `Http::` used
% through the global alias without a `use`, `Http::baseUrl( url )->get( path )`
% ( the url sits in the builder ), `file_get_contents( url )`, `curl_*`.
%
% No taint check here, dataflow is composed on top.
% -----------------------------------------------------------------------------

sinks_ssrf_php(Call) :-
    php_ssrf_fqn(Fqn),
    kb_call_resolved(Call, Fqn).
sinks_ssrf_php(Call) :-
    laravel_http_verb(Verb),
    kb_call_method_of_return_value(Call, Verb, Inner),
    laravel_pending_request(Inner).

% the fqns are generated first, so kb_call_resolved/2 is looked up by its fqn
php_ssrf_fqn(Fqn) :-
    guzzle_client(Client),
    guzzle_client_method(Method),
    atomic_list_concat([Client, Method], '.', Fqn).
php_ssrf_fqn(Fqn) :-
    laravel_http_verb(Verb),
    atomic_list_concat(['Illuminate.Support.Facades.Http', Verb], '.', Fqn).

guzzle_client('GuzzleHttp.Client').
guzzle_client('GuzzleHttp.Client.__construct').
guzzle_client('GuzzleHttp.ClientInterface').

guzzle_client_method(Method) :- guzzle_verb(Method).
guzzle_client_method(Method) :- guzzle_verb(Verb), atom_concat(Verb, 'Async', Method).
guzzle_client_method(request).
guzzle_client_method(requestAsync).
guzzle_client_method(send).
guzzle_client_method(sendAsync).
guzzle_client_method(sendRequest).
guzzle_client_method('<dhscanner-instrumentation>[dynamic-method]').

guzzle_verb(get).
guzzle_verb(post).
guzzle_verb(put).
guzzle_verb(patch).
guzzle_verb(delete).
guzzle_verb(head).
guzzle_verb(options).

% laravel_pending_request( Call ) : `Call` returns a pending request of the
% `Http` facade, a builder on the facade or on another pending request
laravel_pending_request(Call) :-
    laravel_http_builder(Builder),
    atomic_list_concat(['Illuminate.Support.Facades.Http', Builder], '.', Fqn),
    kb_call_resolved(Call, Fqn).
laravel_pending_request(Call) :-
    kb_call_method_of_return_value(Call, Builder, Inner),
    laravel_http_builder(Builder),
    laravel_pending_request(Inner).

laravel_http_verb(get).
laravel_http_verb(head).
laravel_http_verb(post).
laravel_http_verb(put).
laravel_http_verb(patch).
laravel_http_verb(delete).
laravel_http_verb(send).
laravel_http_verb('<dhscanner-instrumentation>[dynamic-method]').

laravel_http_builder(accept).
laravel_http_builder(acceptJson).
laravel_http_builder(asForm).
laravel_http_builder(asJson).
laravel_http_builder(asMultipart).
laravel_http_builder(async).
laravel_http_builder(attach).
laravel_http_builder(beforeSending).
laravel_http_builder(bodyFormat).
laravel_http_builder(connectTimeout).
laravel_http_builder(contentType).
laravel_http_builder(maxRedirects).
laravel_http_builder(retry).
laravel_http_builder(sink).
laravel_http_builder(throw).
laravel_http_builder(throwIf).
laravel_http_builder(throwUnless).
laravel_http_builder(timeout).
laravel_http_builder(withBasicAuth).
laravel_http_builder(withBody).
laravel_http_builder(withCookies).
laravel_http_builder(withDigestAuth).
laravel_http_builder(withHeader).
laravel_http_builder(withHeaders).
laravel_http_builder(withMiddleware).
laravel_http_builder(withOptions).
laravel_http_builder(withQueryParameters).
laravel_http_builder(withRequestMiddleware).
laravel_http_builder(withResponseMiddleware).
laravel_http_builder(withToken).
laravel_http_builder(withUrlParameters).
laravel_http_builder(withUserAgent).
laravel_http_builder(withoutRedirecting).
laravel_http_builder(withoutVerifying).

% -----------------------------------------------------------------------------
% sinks_ssrf_url_arg_php( Call, Arg )
%
% The arg of an outgoing request that holds its url : a value that reaches
% the request only through another arg ( a body, form params, headers ) or
% its receiver ( a builder's body ) does not choose where it goes :
%
%   $client->post( $url, [ 'form_params' => [ 'token' => $t ] ] )   $url ( arg 0 ), not $t
%   $client->request( 'POST', $url, .. )                            $url ( arg 1 )
%   $client->{ $verb }( $url, .. )                                  $url ( arg 0 )
%   Http::withBody( $payload )->post( $url )                        $url ( arg 0 ), not $payload
%   Http::send( 'GET', $url )                                       $url ( arg 1 )
%
% `send` / `sendAsync` / `sendRequest` take a whole request object : arg 0.
% A Guzzle `base_uri` set in the client's constructor is not covered yet.
% -----------------------------------------------------------------------------

sinks_ssrf_url_arg_php(Call, Arg) :-
    guzzle_client(Client),
    guzzle_client_method(Method),
    atomic_list_concat([Client, Method], '.', Fqn),
    kb_call_resolved(Call, Fqn),
    guzzle_url_arg_index(Method, Index),
    kb_arg_i_for_call(Arg, Index, Call).
sinks_ssrf_url_arg_php(Call, Arg) :-
    laravel_http_verb(Verb),
    atomic_list_concat(['Illuminate.Support.Facades.Http', Verb], '.', Fqn),
    kb_call_resolved(Call, Fqn),
    laravel_url_arg_index(Verb, Index),
    kb_arg_i_for_call(Arg, Index, Call).
sinks_ssrf_url_arg_php(Call, Arg) :-
    laravel_http_verb(Verb),
    kb_call_method_of_return_value(Call, Verb, Inner),
    laravel_pending_request(Inner),
    laravel_url_arg_index(Verb, Index),
    kb_arg_i_for_call(Arg, Index, Call).

guzzle_url_arg_index(request, 1) :- !.
guzzle_url_arg_index(requestAsync, 1) :- !.
guzzle_url_arg_index(_, 0).

laravel_url_arg_index(send, 1) :- !.
laravel_url_arg_index(_, 0).
