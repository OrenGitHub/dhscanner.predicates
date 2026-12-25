% fixture : endpoints/nodejs/ghost.pl

% core/server/api/endpoints/tags.js
%
% const controller = {
%   browse: {
%     query(frame) { .. },        <-- query method with frame : an action
%     permissions(frame) { .. },  <-- frame, but not the query method
%     query2(options) { .. }
%   }
% };
%
% const helper = { query(options) { .. } };  <-- query, but no frame

% the action's object literal
kb_call_resolved(startloc_2_11_endloc_6_4_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 'dictify').

% query(frame) : lambda arg 0 of the dict, param 0 = method name, param 1 = frame
kb_arg_i_for_call(startloc_3_5_endloc_3_24_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 0, startloc_2_11_endloc_6_4_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js).
kb_param_i_of_callable(startloc_3_5_endloc_3_10_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 0, startloc_3_5_endloc_3_24_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js).
kb_param_has_name(startloc_3_5_endloc_3_10_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 'query').
kb_param_i_of_callable(startloc_3_11_endloc_3_16_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 1, startloc_3_5_endloc_3_24_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js).
kb_param_has_name(startloc_3_11_endloc_3_16_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 'frame').

% permissions(frame) : lambda arg 1 of the dict
kb_arg_i_for_call(startloc_4_5_endloc_4_30_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 1, startloc_2_11_endloc_6_4_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js).
kb_param_i_of_callable(startloc_4_5_endloc_4_16_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 0, startloc_4_5_endloc_4_30_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js).
kb_param_has_name(startloc_4_5_endloc_4_16_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 'permissions').
kb_param_i_of_callable(startloc_4_17_endloc_4_22_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 1, startloc_4_5_endloc_4_30_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js).
kb_param_has_name(startloc_4_17_endloc_4_22_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 'frame').

% const helper = { query(options) { .. } }
kb_call_resolved(startloc_9_16_endloc_9_44_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 'dictify').
kb_arg_i_for_call(startloc_9_18_endloc_9_42_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 0, startloc_9_16_endloc_9_44_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js).
kb_param_i_of_callable(startloc_9_18_endloc_9_23_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 0, startloc_9_18_endloc_9_42_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js).
kb_param_has_name(startloc_9_18_endloc_9_23_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 'query').
kb_param_i_of_callable(startloc_9_24_endloc_9_31_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 1, startloc_9_18_endloc_9_42_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js).
kb_param_has_name(startloc_9_24_endloc_9_31_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, 'options').

% query(frame) : an action, frame is its user input
must(endpoints_http_ghost(startloc_3_5_endloc_3_24_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, startloc_3_11_endloc_3_16_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js)).
must(endpoints_user_input_ghost(startloc_3_11_endloc_3_16_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js)).

% permissions(frame) : not the query method
must_not(endpoints_http_ghost(startloc_4_5_endloc_4_30_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, _)).
must_not(endpoints_user_input_ghost(startloc_4_17_endloc_4_22_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js)).

% query(options) : no frame
must_not(endpoints_http_ghost(startloc_9_18_endloc_9_42_core_slash_server_slash_api_slash_endpoints_slash_tags_dot_js, _)).
