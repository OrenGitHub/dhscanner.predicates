% fixture : endpoints/nodejs/koa.pl

% src/api/order/controllers/order.ts
%
% export default {
%   async find(ctx) { .. },                    <-- object literal method : an action
%   archive: async (ctx) => { .. },            <-- kv property lambda : an action
%   async count(options) { .. },                <-- param 1 is not ctx
% };
%
% const logger = async (ctx, next) => { .. };  <-- middleware : a plain lambda, not an action

% the object literal
kb_call_resolved(startloc_1_16_endloc_5_2_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'dictify').

% async find(ctx) : lambda arg 0 of the dict, param 0 = method name, param 1 = ctx
kb_arg_i_for_call(startloc_2_3_endloc_2_30_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 0, startloc_1_16_endloc_5_2_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_i_of_callable(startloc_2_9_endloc_2_13_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 0, startloc_2_3_endloc_2_30_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_has_name(startloc_2_9_endloc_2_13_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'find').
kb_param_i_of_callable(startloc_2_14_endloc_2_17_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 1, startloc_2_3_endloc_2_30_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_has_name(startloc_2_14_endloc_2_17_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'ctx').

% archive: async (ctx) => .. : the kv pair is arg 1 of the dict, the lambda is the pair's value
kb_call_resolved(startloc_3_3_endloc_3_40_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, '<dhscanner-instrumentation>[kv]').
kb_arg_i_for_call(startloc_3_3_endloc_3_40_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 1, startloc_1_16_endloc_5_2_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_const_string(startloc_3_3_endloc_3_10_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'archive').
kb_arg_i_for_call(startloc_3_3_endloc_3_10_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 0, startloc_3_3_endloc_3_40_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_arg_i_for_call(startloc_3_12_endloc_3_40_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 1, startloc_3_3_endloc_3_40_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_i_of_callable(startloc_3_19_endloc_3_22_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 0, startloc_3_12_endloc_3_40_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_has_name(startloc_3_19_endloc_3_22_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'ctx').

% async count(options) : lambda arg 2 of the dict, param 1 = options
kb_arg_i_for_call(startloc_4_3_endloc_4_33_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 2, startloc_1_16_endloc_5_2_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_i_of_callable(startloc_4_9_endloc_4_14_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 0, startloc_4_3_endloc_4_33_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_has_name(startloc_4_9_endloc_4_14_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'count').
kb_param_i_of_callable(startloc_4_15_endloc_4_21_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 1, startloc_4_3_endloc_4_33_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_has_name(startloc_4_15_endloc_4_21_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'options').

% const logger = async (ctx, next) => .. : top level lambda, not in a dict
kb_assign_value_to_toplevel_varname(startloc_7_16_endloc_7_50_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'logger', 'src/api/order/controllers/order.ts', 'src/api/order/controllers').
kb_param_i_of_callable(startloc_7_23_endloc_7_26_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 0, startloc_7_16_endloc_7_50_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_has_name(startloc_7_23_endloc_7_26_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'ctx').
kb_param_i_of_callable(startloc_7_28_endloc_7_32_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 1, startloc_7_16_endloc_7_50_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts).
kb_param_has_name(startloc_7_28_endloc_7_32_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, 'next').

% object literal method : an action, ctx is its user input
must(endpoints_http_koa(startloc_2_3_endloc_2_30_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, startloc_2_14_endloc_2_17_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts)).
must(endpoints_user_input_koa(startloc_2_14_endloc_2_17_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts)).
% kv property lambda : an action
must(endpoints_http_koa(startloc_3_12_endloc_3_40_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, startloc_3_19_endloc_3_22_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts)).

% param 1 is not ctx
must_not(endpoints_http_koa(startloc_4_3_endloc_4_33_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, _)).
% the method name param is not user input
must_not(endpoints_user_input_koa(startloc_2_9_endloc_2_13_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts)).
% middleware lambda
must_not(endpoints_http_koa(startloc_7_16_endloc_7_50_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, _)).
must_not(endpoints_user_input_koa(startloc_7_23_endloc_7_26_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts)).

% wired into the family apis
must(endpoints_http(startloc_2_3_endloc_2_30_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, unknown, startloc_2_14_endloc_2_17_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts, '{?}')).
must(endpoints_user_input(startloc_3_19_endloc_3_22_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts)).
must_not(endpoints_user_input(startloc_7_23_endloc_7_26_src_slash_api_slash_order_slash_controllers_slash_order_dot_ts)).
