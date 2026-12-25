% fixture : callgraph/nodejs/module.pl
%
% core/server/api/endpoints/db.js
%
%  3  const dbBackup = require( '../../data/db/backup' );
% 10  async query( frame ) {                                  <-- Caller
% 11    return dbBackup.readBackup( frame.options.filename ); <-- Call
% 12  }
%
% core/server/data/db/backup.js
%
%  5  const readBackup = async ( filename ) => { .. };        <-- a callee ( top level lambda )
%  9  function writeBackup( data ) { .. }                     <-- a callee ( function )
% 12  const exporter = { .. };                                <-- a top level value
%
% core/server/data/models.js
%
%  2  const Post = require( './post' );
%  4  Post.readBackup();                                      <-- `Post` is a value of the module : no edge

kb_called_from(startloc_11_12_endloc_11_55_core_slash_server_slash_api_slash_endpoints_slash_db_dot_js, startloc_10_3_endloc_12_4_core_slash_server_slash_api_slash_endpoints_slash_db_dot_js).
kb_call_method_of_1st_party_imported_name(startloc_11_12_endloc_11_55_core_slash_server_slash_api_slash_endpoints_slash_db_dot_js, readBackup, dbBackup, 'core/server/data/db/backup.js').

kb_assign_value_to_toplevel_varname(startloc_5_20_endloc_7_2_core_slash_server_slash_data_slash_db_slash_backup_dot_js, readBackup, 'core/server/data/db/backup.js', 'core/server/data/db').
kb_callable_source_body_length(startloc_5_20_endloc_7_2_core_slash_server_slash_data_slash_db_slash_backup_dot_js, 120).
kb_func_def(startloc_9_1_endloc_11_2_core_slash_server_slash_data_slash_db_slash_backup_dot_js, writeBackup, 'core/server/data/db/backup.js', 'core/server/data/db').
kb_assign_value_to_toplevel_varname(startloc_12_18_endloc_12_24_core_slash_server_slash_data_slash_db_slash_backup_dot_js, exporter, 'core/server/data/db/backup.js', 'core/server/data/db').

% Post.readBackup() where `Post` is a top level value of the target module
kb_called_from(startloc_4_1_endloc_4_18_core_slash_server_slash_data_slash_models_dot_js, startloc_1_1_endloc_9_1_core_slash_server_slash_data_slash_models_dot_js).
kb_call_method_of_1st_party_imported_name(startloc_4_1_endloc_4_18_core_slash_server_slash_data_slash_models_dot_js, readBackup, 'Post', 'core/server/data/db/backup.js').
kb_assign_value_to_toplevel_varname(startloc_20_14_endloc_20_30_core_slash_server_slash_data_slash_db_slash_backup_dot_js, 'Post', 'core/server/data/db/backup.js', 'core/server/data/db').

% dbBackup.readBackup -> the top level lambda readBackup
must(callgraph_module_function(startloc_10_3_endloc_12_4_core_slash_server_slash_api_slash_endpoints_slash_db_dot_js, startloc_5_20_endloc_7_2_core_slash_server_slash_data_slash_db_slash_backup_dot_js)).
% a top level value that is no callable is no callee
must_not(callgraph_module_function(startloc_10_3_endloc_12_4_core_slash_server_slash_api_slash_endpoints_slash_db_dot_js, startloc_12_18_endloc_12_24_core_slash_server_slash_data_slash_db_slash_backup_dot_js)).
% `Post` names a value of the module : not the module
must_not(callgraph_module_function(startloc_1_1_endloc_9_1_core_slash_server_slash_data_slash_models_dot_js, _)).
% the call is bound too ( dataflow binds its args to the lambda's params )
must(callgraph_module_function_callee(startloc_11_12_endloc_11_55_core_slash_server_slash_api_slash_endpoints_slash_db_dot_js, startloc_5_20_endloc_7_2_core_slash_server_slash_data_slash_db_slash_backup_dot_js)).

% ---------------------------------------------------------------------------
% callgraph_module_export_callee : through exported objects
%
% services/themes/storage.js
% 42  module.exports = { getZip: async ( themeName ) => { .. } };
% services/themes/index.js
%  3  const storage = require( './storage' );
% 10  module.exports = { api: { getZip: storage.getZip }, name: 'x' };
% api/endpoints/themes.js
% 155   themeService.api.getZip( themeName );        <-- Call
% 156   themeService.api.name( themeName );          <-- `name` is no callable

% storage.js : the exported object, a [kv] getZip -> lambda
kb_call_resolved(startloc_42_1_endloc_42_15_storage_dot_js, '<dhscanner-instrumentation>[module_exports]').
kb_called_from_script(startloc_42_1_endloc_42_15_storage_dot_js, 'core/server/services/themes/storage.js').
kb_arg_i_for_call(startloc_42_18_endloc_56_2_storage_dot_js, 0, startloc_42_1_endloc_42_15_storage_dot_js).
kb_call_resolved(startloc_42_18_endloc_56_2_storage_dot_js, dictify).
kb_call_resolved(startloc_43_3_endloc_55_4_storage_dot_js, '<dhscanner-instrumentation>[kv]').
kb_arg_i_for_call(startloc_43_3_endloc_55_4_storage_dot_js, 0, startloc_42_18_endloc_56_2_storage_dot_js).
kb_arg_i_for_call(startloc_43_3_endloc_43_9_storage_dot_js, 0, startloc_43_3_endloc_55_4_storage_dot_js).
kb_const_string(startloc_43_3_endloc_43_9_storage_dot_js, getZip).
kb_arg_i_for_call(startloc_43_11_endloc_55_4_storage_dot_js, 1, startloc_43_3_endloc_55_4_storage_dot_js).
kb_callable_source_body_length(startloc_43_11_endloc_55_4_storage_dot_js, 12).

% index.js : { api: { getZip: storage.getZip }, name: 'x' }
kb_call_resolved(startloc_10_1_endloc_10_15_index_dot_js, '<dhscanner-instrumentation>[module_exports]').
kb_called_from_script(startloc_10_1_endloc_10_15_index_dot_js, 'core/server/services/themes/index.js').
kb_arg_i_for_call(startloc_10_18_endloc_12_2_index_dot_js, 0, startloc_10_1_endloc_10_15_index_dot_js).
kb_call_resolved(startloc_10_18_endloc_12_2_index_dot_js, dictify).
kb_call_resolved(startloc_11_3_endloc_11_40_index_dot_js, '<dhscanner-instrumentation>[kv]').
kb_arg_i_for_call(startloc_11_3_endloc_11_40_index_dot_js, 0, startloc_10_18_endloc_12_2_index_dot_js).
kb_arg_i_for_call(startloc_11_3_endloc_11_6_index_dot_js, 0, startloc_11_3_endloc_11_40_index_dot_js).
kb_const_string(startloc_11_3_endloc_11_6_index_dot_js, api).
kb_arg_i_for_call(startloc_11_8_endloc_11_40_index_dot_js, 1, startloc_11_3_endloc_11_40_index_dot_js).
kb_call_resolved(startloc_11_8_endloc_11_40_index_dot_js, dictify).
kb_call_resolved(startloc_11_10_endloc_11_38_index_dot_js, '<dhscanner-instrumentation>[kv]').
kb_arg_i_for_call(startloc_11_10_endloc_11_38_index_dot_js, 0, startloc_11_8_endloc_11_40_index_dot_js).
kb_arg_i_for_call(startloc_11_10_endloc_11_16_index_dot_js, 0, startloc_11_10_endloc_11_38_index_dot_js).
kb_const_string(startloc_11_10_endloc_11_16_index_dot_js, getZip).
kb_arg_i_for_call(startloc_11_18_endloc_11_32_index_dot_js, 1, startloc_11_10_endloc_11_38_index_dot_js).
kb_field_read_of_1st_party_imported_name(startloc_11_18_endloc_11_32_index_dot_js, getZip, storage, 'core/server/services/themes/storage.js').
kb_call_resolved(startloc_11_42_endloc_11_50_index_dot_js, '<dhscanner-instrumentation>[kv]').
kb_arg_i_for_call(startloc_11_42_endloc_11_50_index_dot_js, 1, startloc_10_18_endloc_12_2_index_dot_js).
kb_arg_i_for_call(startloc_11_42_endloc_11_46_index_dot_js, 0, startloc_11_42_endloc_11_50_index_dot_js).
kb_const_string(startloc_11_42_endloc_11_46_index_dot_js, name).
kb_arg_i_for_call(startloc_11_48_endloc_11_50_index_dot_js, 1, startloc_11_42_endloc_11_50_index_dot_js).
kb_const_string(startloc_11_48_endloc_11_50_index_dot_js, x).

% themes.js : themeService.api.getZip( .. ) and themeService.api.name( .. )
kb_field_read_of_1st_party_imported_name(startloc_155_14_endloc_155_30_themes_dot_js, api, themeService, 'core/server/services/themes/index.js').
kb_call_method_of_value(startloc_155_14_endloc_155_48_themes_dot_js, getZip, startloc_155_14_endloc_155_30_themes_dot_js).
kb_call_method_of_value(startloc_156_14_endloc_156_46_themes_dot_js, name, startloc_155_14_endloc_155_30_themes_dot_js).

must(callgraph_module_export_callee(startloc_155_14_endloc_155_48_themes_dot_js, startloc_43_11_endloc_55_4_storage_dot_js)).
% a member that is a constant is no callee
must_not(callgraph_module_export_callee(startloc_156_14_endloc_156_46_themes_dot_js, _)).
% a nested member is no member of the exported object itself : index has no top level getZip
must_not(module_member('core/server/services/themes/index.js', getZip, _)).
