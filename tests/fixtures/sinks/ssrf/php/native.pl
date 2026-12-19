% fixture : sinks/ssrf/php/native.pl

% app/Services/Hook.php

% ( new Client( [] ) )->get( $url )
kb_call_resolved(startloc_10_9_endloc_10_40_app_slash_Services_slash_Hook_dot_php, 'GuzzleHttp.Client.__construct.get').
% $client->post( $url ) on a typed `Client $client`
kb_call_resolved(startloc_11_9_endloc_11_40_app_slash_Services_slash_Hook_dot_php, 'GuzzleHttp.Client.post').
% $client->request( 'GET', $url )
kb_call_resolved(startloc_12_9_endloc_12_40_app_slash_Services_slash_Hook_dot_php, 'GuzzleHttp.Client.__construct.request').
% $client->{ $verb }( $url, [] )
kb_call_resolved(startloc_13_9_endloc_13_40_app_slash_Services_slash_Hook_dot_php, 'GuzzleHttp.Client.__construct.<dhscanner-instrumentation>[dynamic-method]').
% $client->getAsync( $url )
kb_call_resolved(startloc_14_9_endloc_14_40_app_slash_Services_slash_Hook_dot_php, 'GuzzleHttp.Client.getAsync').
% Http::get( $url )
kb_call_resolved(startloc_15_9_endloc_15_40_app_slash_Services_slash_Hook_dot_php, 'Illuminate.Support.Facades.Http.get').

% Http::withHeaders( [] )->post( $url )
kb_call_resolved(startloc_16_9_endloc_16_30_app_slash_Services_slash_Hook_dot_php, 'Illuminate.Support.Facades.Http.withHeaders').
kb_call_resolved(startloc_16_9_endloc_16_45_app_slash_Services_slash_Hook_dot_php, 'Illuminate.Support.Facades.Http.withHeaders.post').
kb_call_method_of_return_value(startloc_16_9_endloc_16_45_app_slash_Services_slash_Hook_dot_php, post, startloc_16_9_endloc_16_30_app_slash_Services_slash_Hook_dot_php).

% Http::timeout( 5 )->retry( 3 )->get( $url )
kb_call_resolved(startloc_17_9_endloc_17_25_app_slash_Services_slash_Hook_dot_php, 'Illuminate.Support.Facades.Http.timeout').
kb_call_method_of_return_value(startloc_17_9_endloc_17_35_app_slash_Services_slash_Hook_dot_php, retry, startloc_17_9_endloc_17_25_app_slash_Services_slash_Hook_dot_php).
kb_call_method_of_return_value(startloc_17_9_endloc_17_50_app_slash_Services_slash_Hook_dot_php, get, startloc_17_9_endloc_17_35_app_slash_Services_slash_Hook_dot_php).

% building a client sends nothing
kb_call_resolved(startloc_20_9_endloc_20_30_app_slash_Services_slash_Hook_dot_php, 'GuzzleHttp.Client.__construct').
% a method of the client that is not a request
kb_call_resolved(startloc_21_9_endloc_21_30_app_slash_Services_slash_Hook_dot_php, 'GuzzleHttp.Client.getConfig').
% a builder alone sends nothing
kb_call_resolved(startloc_22_9_endloc_22_30_app_slash_Services_slash_Hook_dot_php, 'Illuminate.Support.Facades.Http.withOptions').
% a client of unknown type : too generic
kb_call_resolved(startloc_23_9_endloc_23_30_app_slash_Services_slash_Hook_dot_php, 'Unknown.get').
% a method of the response, not a request
kb_call_resolved(startloc_24_9_endloc_24_30_app_slash_Services_slash_Hook_dot_php, 'Illuminate.Support.Facades.Http.get.json').
% get on the return value of something that is not a pending request ( a cache )
kb_call_resolved(startloc_25_9_endloc_25_25_app_slash_Services_slash_Hook_dot_php, 'Illuminate.Support.Facades.Cache.store').
kb_call_method_of_return_value(startloc_25_9_endloc_25_40_app_slash_Services_slash_Hook_dot_php, get, startloc_25_9_endloc_25_25_app_slash_Services_slash_Hook_dot_php).
% json on the response of a request
kb_call_method_of_return_value(startloc_26_9_endloc_26_40_app_slash_Services_slash_Hook_dot_php, json, startloc_16_9_endloc_16_45_app_slash_Services_slash_Hook_dot_php).

must(sinks_ssrf_php(startloc_10_9_endloc_10_40_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_php(startloc_11_9_endloc_11_40_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_php(startloc_12_9_endloc_12_40_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_php(startloc_13_9_endloc_13_40_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_php(startloc_14_9_endloc_14_40_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_php(startloc_15_9_endloc_15_40_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_php(startloc_16_9_endloc_16_45_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_php(startloc_17_9_endloc_17_50_app_slash_Services_slash_Hook_dot_php)).
% wired into the family api
must(sinks_ssrf(startloc_13_9_endloc_13_40_app_slash_Services_slash_Hook_dot_php)).

must_not(sinks_ssrf_php(startloc_20_9_endloc_20_30_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_php(startloc_21_9_endloc_21_30_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_php(startloc_22_9_endloc_22_30_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_php(startloc_23_9_endloc_23_30_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_php(startloc_24_9_endloc_24_30_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_php(startloc_25_9_endloc_25_40_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_php(startloc_26_9_endloc_26_40_app_slash_Services_slash_Hook_dot_php)).
% the builders of the chain are not requests either
must_not(sinks_ssrf_php(startloc_16_9_endloc_16_30_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_php(startloc_17_9_endloc_17_35_app_slash_Services_slash_Hook_dot_php)).

% url args : post( $url, [ form_params ] ) at :11, request( 'GET', $url ) at :12, ->{ $verb }( $url ) at :13, withHeaders( .. )->post( $url ) at :16
kb_arg_i_for_call(startloc_11_22_endloc_11_26_app_slash_Services_slash_Hook_dot_php, 0, startloc_11_9_endloc_11_40_app_slash_Services_slash_Hook_dot_php).
kb_arg_i_for_call(startloc_11_28_endloc_11_39_app_slash_Services_slash_Hook_dot_php, 1, startloc_11_9_endloc_11_40_app_slash_Services_slash_Hook_dot_php).
kb_arg_i_for_call(startloc_12_25_endloc_12_30_app_slash_Services_slash_Hook_dot_php, 0, startloc_12_9_endloc_12_40_app_slash_Services_slash_Hook_dot_php).
kb_arg_i_for_call(startloc_12_32_endloc_12_36_app_slash_Services_slash_Hook_dot_php, 1, startloc_12_9_endloc_12_40_app_slash_Services_slash_Hook_dot_php).
kb_arg_i_for_call(startloc_13_27_endloc_13_31_app_slash_Services_slash_Hook_dot_php, 0, startloc_13_9_endloc_13_40_app_slash_Services_slash_Hook_dot_php).
kb_arg_i_for_call(startloc_13_33_endloc_13_39_app_slash_Services_slash_Hook_dot_php, 1, startloc_13_9_endloc_13_40_app_slash_Services_slash_Hook_dot_php).
kb_arg_i_for_call(startloc_16_36_endloc_16_40_app_slash_Services_slash_Hook_dot_php, 0, startloc_16_9_endloc_16_45_app_slash_Services_slash_Hook_dot_php).

must(sinks_ssrf_url_arg_php(startloc_11_9_endloc_11_40_app_slash_Services_slash_Hook_dot_php, startloc_11_22_endloc_11_26_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_url_arg_php(startloc_12_9_endloc_12_40_app_slash_Services_slash_Hook_dot_php, startloc_12_32_endloc_12_36_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_url_arg_php(startloc_13_9_endloc_13_40_app_slash_Services_slash_Hook_dot_php, startloc_13_27_endloc_13_31_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_url_arg_php(startloc_16_9_endloc_16_45_app_slash_Services_slash_Hook_dot_php, startloc_16_36_endloc_16_40_app_slash_Services_slash_Hook_dot_php)).
must(sinks_ssrf_url_arg(startloc_11_9_endloc_11_40_app_slash_Services_slash_Hook_dot_php, startloc_11_22_endloc_11_26_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_url_arg_php(startloc_11_9_endloc_11_40_app_slash_Services_slash_Hook_dot_php, startloc_11_28_endloc_11_39_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_url_arg_php(startloc_12_9_endloc_12_40_app_slash_Services_slash_Hook_dot_php, startloc_12_25_endloc_12_30_app_slash_Services_slash_Hook_dot_php)).
must_not(sinks_ssrf_url_arg_php(startloc_13_9_endloc_13_40_app_slash_Services_slash_Hook_dot_php, startloc_13_33_endloc_13_39_app_slash_Services_slash_Hook_dot_php)).
