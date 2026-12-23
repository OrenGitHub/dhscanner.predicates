% fixture : callgraph/java/overload.pl

% -----------------------------------------------------------------------------
% ThingsBoard-shaped
%
%   class JacksonUtil {
%       static JsonNode toJsonNode( String value ) { .. }           :10
%       static JsonNode toJsonNode( Path file ) { Files.readAllBytes( file ) }   :20
%       static <T> T toJsonNode( T value ) { .. }                   :30 ( a type variable : Unknown )
%       static void sleep( long millis ) { .. }                     :40
%       static void sleep( Object lock ) { .. }                     :45
%       static void sleep( Device device ) { .. }                   :50 ( 1st party )
%   }
%
%   class RpcController {
%       void handle( String requestBody, int timeout, Path file ) {   :5
%           JacksonUtil.toJsonNode( requestBody );                    :7
%           JacksonUtil.toJsonNode( file );                           :8
%           JacksonUtil.sleep( timeout );                             :9
%       }
%   }

kb_class_def(startloc_1_1_endloc_60_2_util_slash_JacksonUtil_dot_java, 'JacksonUtil', 'util/JacksonUtil.java').

kb_method_of_class(startloc_10_5_endloc_12_6_util_slash_JacksonUtil_dot_java, startloc_1_1_endloc_60_2_util_slash_JacksonUtil_dot_java).
kb_method_has_name(startloc_10_5_endloc_12_6_util_slash_JacksonUtil_dot_java, 'toJsonNode').
kb_param_i_of_callable(startloc_10_39_endloc_10_51_util_slash_JacksonUtil_dot_java, 0, startloc_10_5_endloc_12_6_util_slash_JacksonUtil_dot_java).
kb_param_has_resolved_type(startloc_10_39_endloc_10_51_util_slash_JacksonUtil_dot_java, 'java.lang.String').

kb_method_of_class(startloc_20_5_endloc_22_6_util_slash_JacksonUtil_dot_java, startloc_1_1_endloc_60_2_util_slash_JacksonUtil_dot_java).
kb_method_has_name(startloc_20_5_endloc_22_6_util_slash_JacksonUtil_dot_java, 'toJsonNode').
kb_param_i_of_callable(startloc_20_39_endloc_20_48_util_slash_JacksonUtil_dot_java, 0, startloc_20_5_endloc_22_6_util_slash_JacksonUtil_dot_java).
kb_param_has_resolved_type(startloc_20_39_endloc_20_48_util_slash_JacksonUtil_dot_java, 'java.nio.file.Path').

kb_method_of_class(startloc_30_5_endloc_32_6_util_slash_JacksonUtil_dot_java, startloc_1_1_endloc_60_2_util_slash_JacksonUtil_dot_java).
kb_method_has_name(startloc_30_5_endloc_32_6_util_slash_JacksonUtil_dot_java, 'toJsonNode').
kb_param_i_of_callable(startloc_30_35_endloc_30_42_util_slash_JacksonUtil_dot_java, 0, startloc_30_5_endloc_32_6_util_slash_JacksonUtil_dot_java).
kb_param_has_resolved_type(startloc_30_35_endloc_30_42_util_slash_JacksonUtil_dot_java, 'Unknown').

kb_method_of_class(startloc_40_5_endloc_42_6_util_slash_JacksonUtil_dot_java, startloc_1_1_endloc_60_2_util_slash_JacksonUtil_dot_java).
kb_method_has_name(startloc_40_5_endloc_42_6_util_slash_JacksonUtil_dot_java, 'sleep').
kb_param_i_of_callable(startloc_40_30_endloc_40_41_util_slash_JacksonUtil_dot_java, 0, startloc_40_5_endloc_42_6_util_slash_JacksonUtil_dot_java).
kb_param_has_resolved_type(startloc_40_30_endloc_40_41_util_slash_JacksonUtil_dot_java, 'java.lang.Long').

kb_method_of_class(startloc_45_5_endloc_47_6_util_slash_JacksonUtil_dot_java, startloc_1_1_endloc_60_2_util_slash_JacksonUtil_dot_java).
kb_method_has_name(startloc_45_5_endloc_47_6_util_slash_JacksonUtil_dot_java, 'sleep').
kb_param_i_of_callable(startloc_45_30_endloc_45_41_util_slash_JacksonUtil_dot_java, 0, startloc_45_5_endloc_47_6_util_slash_JacksonUtil_dot_java).
kb_param_has_resolved_type(startloc_45_30_endloc_45_41_util_slash_JacksonUtil_dot_java, 'java.lang.Object').

kb_method_of_class(startloc_50_5_endloc_52_6_util_slash_JacksonUtil_dot_java, startloc_1_1_endloc_60_2_util_slash_JacksonUtil_dot_java).
kb_method_has_name(startloc_50_5_endloc_52_6_util_slash_JacksonUtil_dot_java, 'sleep').
kb_param_i_of_callable(startloc_50_30_endloc_50_43_util_slash_JacksonUtil_dot_java, 0, startloc_50_5_endloc_52_6_util_slash_JacksonUtil_dot_java).
kb_param_has_resolved_type(startloc_50_30_endloc_50_43_util_slash_JacksonUtil_dot_java, '<1st-party>[data/Device.java].Device').

% class RpcController
kb_class_def(startloc_1_1_endloc_20_2_web_slash_RpcController_dot_java, 'RpcController', 'web/RpcController.java').
kb_method_of_class(startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java, startloc_1_1_endloc_20_2_web_slash_RpcController_dot_java).
kb_method_has_name(startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java, 'handle').
kb_param_i_of_callable(startloc_5_17_endloc_5_35_web_slash_RpcController_dot_java, 0, startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java).
kb_param_has_resolved_type(startloc_5_17_endloc_5_35_web_slash_RpcController_dot_java, 'java.lang.String').
kb_param_i_of_callable(startloc_5_37_endloc_5_48_web_slash_RpcController_dot_java, 1, startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java).
kb_param_has_resolved_type(startloc_5_37_endloc_5_48_web_slash_RpcController_dot_java, 'java.lang.Integer').
kb_param_i_of_callable(startloc_5_50_endloc_5_59_web_slash_RpcController_dot_java, 2, startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java).
kb_param_has_resolved_type(startloc_5_50_endloc_5_59_web_slash_RpcController_dot_java, 'java.nio.file.Path').

% String in = body.get( "in" ).asText();  JacksonUtil.toJsonNode( in ) :6
kb_var_has_resolved_type(startloc_6_9_endloc_6_44_web_slash_RpcController_dot_java, 'java.lang.String').
kb_called_from(startloc_6_50_endloc_6_75_web_slash_RpcController_dot_java, startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java).
kb_call_method_of_1st_party_imported_name(startloc_6_50_endloc_6_75_web_slash_RpcController_dot_java, 'toJsonNode', 'JacksonUtil', 'util/JacksonUtil.java').
kb_arg_i_for_call(startloc_6_9_endloc_6_44_web_slash_RpcController_dot_java, 0, startloc_6_50_endloc_6_75_web_slash_RpcController_dot_java).

% JacksonUtil.toJsonNode( requestBody ) :7
kb_called_from(startloc_7_9_endloc_7_45_web_slash_RpcController_dot_java, startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java).
kb_call_method_of_1st_party_imported_name(startloc_7_9_endloc_7_45_web_slash_RpcController_dot_java, 'toJsonNode', 'JacksonUtil', 'util/JacksonUtil.java').
kb_arg_i_for_call(startloc_5_17_endloc_5_35_web_slash_RpcController_dot_java, 0, startloc_7_9_endloc_7_45_web_slash_RpcController_dot_java).

% JacksonUtil.toJsonNode( file ) :8
kb_called_from(startloc_8_9_endloc_8_38_web_slash_RpcController_dot_java, startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java).
kb_call_method_of_1st_party_imported_name(startloc_8_9_endloc_8_38_web_slash_RpcController_dot_java, 'toJsonNode', 'JacksonUtil', 'util/JacksonUtil.java').
kb_arg_i_for_call(startloc_5_50_endloc_5_59_web_slash_RpcController_dot_java, 0, startloc_8_9_endloc_8_38_web_slash_RpcController_dot_java).

% JacksonUtil.sleep( timeout ) :9
kb_called_from(startloc_9_9_endloc_9_36_web_slash_RpcController_dot_java, startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java).
kb_call_method_of_1st_party_imported_name(startloc_9_9_endloc_9_36_web_slash_RpcController_dot_java, 'sleep', 'JacksonUtil', 'util/JacksonUtil.java').
kb_arg_i_for_call(startloc_5_37_endloc_5_48_web_slash_RpcController_dot_java, 0, startloc_9_9_endloc_9_36_web_slash_RpcController_dot_java).

% a String arg binds toJsonNode( String ) and the generic one, never toJsonNode( Path )
must(callgraph_call_fits(startloc_7_9_endloc_7_45_web_slash_RpcController_dot_java, startloc_10_5_endloc_12_6_util_slash_JacksonUtil_dot_java)).
must(callgraph_call_fits(startloc_7_9_endloc_7_45_web_slash_RpcController_dot_java, startloc_30_5_endloc_32_6_util_slash_JacksonUtil_dot_java)).
must_not(callgraph_call_fits(startloc_7_9_endloc_7_45_web_slash_RpcController_dot_java, startloc_20_5_endloc_22_6_util_slash_JacksonUtil_dot_java)).

% a Path arg binds toJsonNode( Path ), never toJsonNode( String )
must(callgraph_call_fits(startloc_8_9_endloc_8_38_web_slash_RpcController_dot_java, startloc_20_5_endloc_22_6_util_slash_JacksonUtil_dot_java)).
must_not(callgraph_call_fits(startloc_8_9_endloc_8_38_web_slash_RpcController_dot_java, startloc_10_5_endloc_12_6_util_slash_JacksonUtil_dot_java)).

% an int widens to long and boxes to Object, it is never a 1st party Device
must(callgraph_call_fits(startloc_9_9_endloc_9_36_web_slash_RpcController_dot_java, startloc_40_5_endloc_42_6_util_slash_JacksonUtil_dot_java)).
must(callgraph_call_fits(startloc_9_9_endloc_9_36_web_slash_RpcController_dot_java, startloc_45_5_endloc_47_6_util_slash_JacksonUtil_dot_java)).
must_not(callgraph_call_fits(startloc_9_9_endloc_9_36_web_slash_RpcController_dot_java, startloc_50_5_endloc_52_6_util_slash_JacksonUtil_dot_java)).

% the callgraph edge and the dataflow step follow
must(callgraph_java_dispatch(startloc_5_5_endloc_10_6_web_slash_RpcController_dot_java, startloc_10_5_endloc_12_6_util_slash_JacksonUtil_dot_java)).
must_not(dataflow_arg_to_param(startloc_5_17_endloc_5_35_web_slash_RpcController_dot_java, startloc_20_39_endloc_20_48_util_slash_JacksonUtil_dot_java)).
must(dataflow_arg_to_param(startloc_5_17_endloc_5_35_web_slash_RpcController_dot_java, startloc_10_39_endloc_10_51_util_slash_JacksonUtil_dot_java)).

% a String local binds toJsonNode( String ), never toJsonNode( Path )
must(callgraph_call_fits(startloc_6_50_endloc_6_75_web_slash_RpcController_dot_java, startloc_10_5_endloc_12_6_util_slash_JacksonUtil_dot_java)).
must_not(callgraph_call_fits(startloc_6_50_endloc_6_75_web_slash_RpcController_dot_java, startloc_20_5_endloc_22_6_util_slash_JacksonUtil_dot_java)).
must_not(dataflow_arg_to_param(startloc_6_9_endloc_6_44_web_slash_RpcController_dot_java, startloc_20_39_endloc_20_48_util_slash_JacksonUtil_dot_java)).
