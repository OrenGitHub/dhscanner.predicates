% fixture : dataflow/api.pl

% -----------------------------------------------------------------------------
% intra-procedural edges, app/views.py

% url = request.args.get( 'u' )         ( call -> url )
kb_dataflow_edge(startloc_5_11_endloc_5_34_app_slash_views_dot_py, startloc_5_5_endloc_5_8_app_slash_views_dot_py).
% target = url                          ( url -> target )
kb_dataflow_edge(startloc_5_5_endloc_5_8_app_slash_views_dot_py, startloc_6_5_endloc_6_11_app_slash_views_dot_py).
% requests.get( target )                ( target -> arg )
kb_dataflow_edge(startloc_6_5_endloc_6_11_app_slash_views_dot_py, startloc_7_18_endloc_7_24_app_slash_views_dot_py).
% a shortcut : also requests.get( url ) ( url -> arg directly )
kb_dataflow_edge(startloc_5_5_endloc_5_8_app_slash_views_dot_py, startloc_8_18_endloc_8_21_app_slash_views_dot_py).
kb_dataflow_edge(startloc_6_5_endloc_6_11_app_slash_views_dot_py, startloc_8_18_endloc_8_21_app_slash_views_dot_py).

% a loop : while ...: a = b ; b = a ; then print( b )
kb_dataflow_edge(startloc_10_5_endloc_10_6_app_slash_views_dot_py, startloc_11_5_endloc_11_6_app_slash_views_dot_py).
kb_dataflow_edge(startloc_11_5_endloc_11_6_app_slash_views_dot_py, startloc_10_5_endloc_10_6_app_slash_views_dot_py).
kb_dataflow_edge(startloc_11_5_endloc_11_6_app_slash_views_dot_py, startloc_12_11_endloc_12_12_app_slash_views_dot_py).

% a broken chain : x = input() ... ( nothing ) ... y = 'const' ; f( y )
kb_dataflow_edge(startloc_14_9_endloc_14_16_app_slash_views_dot_py, startloc_14_5_endloc_14_6_app_slash_views_dot_py).
kb_dataflow_edge(startloc_15_5_endloc_15_6_app_slash_views_dot_py, startloc_16_7_endloc_16_8_app_slash_views_dot_py).

% eleven assignments in a row : v0 -> v1 -> ... -> v11 ( past the 10 edge bound )
kb_dataflow_edge(startloc_20_5_endloc_20_7_app_slash_views_dot_py, startloc_21_5_endloc_21_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_21_5_endloc_21_7_app_slash_views_dot_py, startloc_22_5_endloc_22_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_22_5_endloc_22_7_app_slash_views_dot_py, startloc_23_5_endloc_23_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_23_5_endloc_23_7_app_slash_views_dot_py, startloc_24_5_endloc_24_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_24_5_endloc_24_7_app_slash_views_dot_py, startloc_25_5_endloc_25_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_25_5_endloc_25_7_app_slash_views_dot_py, startloc_26_5_endloc_26_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_26_5_endloc_26_7_app_slash_views_dot_py, startloc_27_5_endloc_27_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_27_5_endloc_27_7_app_slash_views_dot_py, startloc_28_5_endloc_28_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_28_5_endloc_28_7_app_slash_views_dot_py, startloc_29_5_endloc_29_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_29_5_endloc_29_7_app_slash_views_dot_py, startloc_30_5_endloc_30_7_app_slash_views_dot_py).
kb_dataflow_edge(startloc_30_5_endloc_30_7_app_slash_views_dot_py, startloc_31_5_endloc_31_8_app_slash_views_dot_py).

% -----------------------------------------------------------------------------
% inter-procedural : app/views.py calls 1st party helpers in app/utils.py

% name = request.args.get( 'n' ) ; run_user( name )      run_user imported from app/utils.py
kb_dataflow_edge(startloc_40_12_endloc_40_35_app_slash_views_dot_py, startloc_40_5_endloc_40_9_app_slash_views_dot_py).
kb_dataflow_edge(startloc_40_5_endloc_40_9_app_slash_views_dot_py, startloc_41_14_endloc_41_18_app_slash_views_dot_py).
kb_arg_i_for_call(startloc_41_14_endloc_41_18_app_slash_views_dot_py, 0, startloc_41_5_endloc_41_19_app_slash_views_dot_py).
kb_call_1st_party_func_defined_in_file(startloc_41_5_endloc_41_19_app_slash_views_dot_py, 'run_user', 'app/utils.py').
% def run_user( cmd ): os.system( cmd )
kb_func_def(startloc_3_1_endloc_4_23_app_slash_utils_dot_py, 'run_user', 'app/utils.py', 'app').
kb_param_i_of_callable(startloc_3_14_endloc_3_17_app_slash_utils_dot_py, 0, startloc_3_1_endloc_4_23_app_slash_utils_dot_py).
kb_dataflow_edge(startloc_3_14_endloc_3_17_app_slash_utils_dot_py, startloc_4_15_endloc_4_18_app_slash_utils_dot_py).

% path = request.args.get( 'p' ) ; read_file( path )     read_file resolved through its dir
kb_dataflow_edge(startloc_44_12_endloc_44_35_app_slash_views_dot_py, startloc_44_5_endloc_44_9_app_slash_views_dot_py).
kb_dataflow_edge(startloc_44_5_endloc_44_9_app_slash_views_dot_py, startloc_45_15_endloc_45_19_app_slash_views_dot_py).
kb_arg_i_for_call(startloc_45_15_endloc_45_19_app_slash_views_dot_py, 0, startloc_45_5_endloc_45_20_app_slash_views_dot_py).
kb_call_1st_party_func_defined_in_dir(startloc_45_5_endloc_45_20_app_slash_views_dot_py, 'read_file', 'app').
% def read_file( p ): return open( p ).read()
kb_func_def(startloc_7_1_endloc_8_30_app_slash_utils_dot_py, 'read_file', 'app/utils.py', 'app').
kb_param_i_of_callable(startloc_7_15_endloc_7_16_app_slash_utils_dot_py, 0, startloc_7_1_endloc_8_30_app_slash_utils_dot_py).
kb_dataflow_edge(startloc_7_15_endloc_7_16_app_slash_utils_dot_py, startloc_8_17_endloc_8_18_app_slash_utils_dot_py).

% tag = request.args.get( 't' ) ; log_it( 'info', tag )  tag is arg 1, log_it has a single param
kb_dataflow_edge(startloc_48_11_endloc_48_34_app_slash_views_dot_py, startloc_48_5_endloc_48_8_app_slash_views_dot_py).
kb_dataflow_edge(startloc_48_5_endloc_48_8_app_slash_views_dot_py, startloc_49_20_endloc_49_23_app_slash_views_dot_py).
kb_arg_i_for_call(startloc_49_12_endloc_49_18_app_slash_views_dot_py, 0, startloc_49_5_endloc_49_24_app_slash_views_dot_py).
kb_arg_i_for_call(startloc_49_20_endloc_49_23_app_slash_views_dot_py, 1, startloc_49_5_endloc_49_24_app_slash_views_dot_py).
kb_call_1st_party_func_defined_in_file(startloc_49_5_endloc_49_24_app_slash_views_dot_py, 'log_it', 'app/utils.py').
% def log_it( level ): logger.log( level )
kb_func_def(startloc_11_1_endloc_12_25_app_slash_utils_dot_py, 'log_it', 'app/utils.py', 'app').
kb_param_i_of_callable(startloc_11_12_endloc_11_17_app_slash_utils_dot_py, 0, startloc_11_1_endloc_12_25_app_slash_utils_dot_py).
kb_dataflow_edge(startloc_11_12_endloc_11_17_app_slash_utils_dot_py, startloc_12_19_endloc_12_24_app_slash_utils_dot_py).

% -----------------------------------------------------------------------------
% inter-procedural : a ruby method of a 1st party class ( OrenGitHub/dhscanner.runner#152 )
%
% app/controllers/categories_controller.rb
%   category_id = params[:category_id].to_i                                                     :357
%   CategoryUser.set_notification_level_for_category(current_user, notification_level, category_id)   :360
% app/models/category_user.rb
%   def self.set_notification_level_for_category(user, level, category_id)                     :67
%     CategoryUser.find(category_id)                                                            :68
%
% ( :68 is made positional here : the real line is `where(user:, category_id:)`, a `key:` arg,
% which kbgen gets as a 9999 placeholder, no edge until OrenGitHub/dhscanner.runner#152 step 5 )

kb_class_def(startloc_3_39_endloc_3_51_app_slash_models_slash_category_user_dot_rb, 'CategoryUser', 'app/models/category_user.rb').
kb_method_of_class(startloc_67_1834_endloc_85_2382_app_slash_models_slash_category_user_dot_rb, startloc_3_39_endloc_3_51_app_slash_models_slash_category_user_dot_rb).
kb_method_has_name(startloc_67_1834_endloc_85_2382_app_slash_models_slash_category_user_dot_rb, 'set_notification_level_for_category').
kb_param_i_of_callable(startloc_67_1879_endloc_67_1883_app_slash_models_slash_category_user_dot_rb, 0, startloc_67_1834_endloc_85_2382_app_slash_models_slash_category_user_dot_rb).
kb_param_i_of_callable(startloc_67_1885_endloc_67_1890_app_slash_models_slash_category_user_dot_rb, 1, startloc_67_1834_endloc_85_2382_app_slash_models_slash_category_user_dot_rb).
kb_param_i_of_callable(startloc_67_1892_endloc_67_1903_app_slash_models_slash_category_user_dot_rb, 2, startloc_67_1834_endloc_85_2382_app_slash_models_slash_category_user_dot_rb).
kb_dataflow_edge(startloc_67_1892_endloc_67_1903_app_slash_models_slash_category_user_dot_rb, startloc_68_1915_endloc_68_1960_app_slash_models_slash_category_user_dot_rb).

% params[:category_id].to_i -> category_id ( the local, by its definition site ) -> arg 2
kb_dataflow_edge(startloc_357_11716_endloc_357_11741_app_slash_controllers_slash_categories_controller_dot_rb, startloc_357_11702_endloc_357_11713_app_slash_controllers_slash_categories_controller_dot_rb).
kb_arg_i_for_call(startloc_357_11702_endloc_357_11713_app_slash_controllers_slash_categories_controller_dot_rb, 2, startloc_360_11808_endloc_360_11903_app_slash_controllers_slash_categories_controller_dot_rb).
kb_arg_i_for_call(startloc_358_11747_endloc_358_11765_app_slash_controllers_slash_categories_controller_dot_rb, 1, startloc_360_11808_endloc_360_11903_app_slash_controllers_slash_categories_controller_dot_rb).
kb_call_method_of_class(startloc_360_11808_endloc_360_11903_app_slash_controllers_slash_categories_controller_dot_rb, 'set_notification_level_for_category', startloc_3_39_endloc_3_51_app_slash_models_slash_category_user_dot_rb).

% CategoryUser.find_by(id: x) : an ActiveRecord finder, no 1st party method
kb_arg_i_for_call(startloc_370_25_endloc_370_30_app_slash_controllers_slash_categories_controller_dot_rb, 0, startloc_370_5_endloc_370_31_app_slash_controllers_slash_categories_controller_dot_rb).
kb_call_method_of_class(startloc_370_5_endloc_370_31_app_slash_controllers_slash_categories_controller_dot_rb, 'find_by', startloc_3_39_endloc_3_51_app_slash_models_slash_category_user_dot_rb).

% -----------------------------------------------------------------------------
% inter-procedural : a value returned by a ruby method flows to its call ( OrenGitHub/dhscanner.runner#158 )
%
% app/controllers/slack_uploads_controller.rb ( Chatwoot, the real kb facts )
%   class SlackUploadsController < ApplicationController                         :1
%     def show                                                                  :5
%       redirect_to blob_url                                                     :7
%       redirect_to avatar_url                                                   :9
%     def avatar_url                                                            :28
%       "#{base_url}/integrations/slack/#{params[:sender_type]}.png"             :30

kb_class_def(startloc_1_6_endloc_1_28_app_slash_controllers_slash_slack_uploads_controller_dot_rb, 'SlackUploadsController', 'app/controllers/slack_uploads_controller.rb').
kb_method_of_class(startloc_5_148_endloc_11_254_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_1_6_endloc_1_28_app_slash_controllers_slash_slack_uploads_controller_dot_rb).
kb_method_has_name(startloc_5_148_endloc_11_254_app_slash_controllers_slash_slack_uploads_controller_dot_rb, 'show').
kb_method_of_class(startloc_28_591_endloc_31_725_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_1_6_endloc_1_28_app_slash_controllers_slash_slack_uploads_controller_dot_rb).
kb_method_has_name(startloc_28_591_endloc_31_725_app_slash_controllers_slash_slack_uploads_controller_dot_rb, 'avatar_url').

% params -> params[:sender_type] -> the fstring, which avatar_url returns
kb_dataflow_edge(startloc_30_692_endloc_30_698_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_30_692_endloc_30_712_app_slash_controllers_slash_slack_uploads_controller_dot_rb).
kb_dataflow_edge(startloc_30_692_endloc_30_712_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_30_658_endloc_30_718_app_slash_controllers_slash_slack_uploads_controller_dot_rb).
kb_callable_returns_value(startloc_28_591_endloc_31_725_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_30_658_endloc_30_718_app_slash_controllers_slash_slack_uploads_controller_dot_rb).

% redirect_to avatar_url : the call of avatar_url -> redirect_to
kb_call_method_of_class(startloc_9_228_endloc_9_238_app_slash_controllers_slash_slack_uploads_controller_dot_rb, 'avatar_url', startloc_1_6_endloc_1_28_app_slash_controllers_slash_slack_uploads_controller_dot_rb).
kb_dataflow_edge(startloc_9_228_endloc_9_238_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_9_216_endloc_9_238_app_slash_controllers_slash_slack_uploads_controller_dot_rb).

% redirect_to blob_url : blob_url is not defined in the class, so no callee
kb_call_method_of_class(startloc_7_190_endloc_7_198_app_slash_controllers_slash_slack_uploads_controller_dot_rb, 'blob_url', startloc_1_6_endloc_1_28_app_slash_controllers_slash_slack_uploads_controller_dot_rb).
kb_dataflow_edge(startloc_7_190_endloc_7_198_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_7_178_endloc_7_198_app_slash_controllers_slash_slack_uploads_controller_dot_rb).

% -----------------------------------------------------------------------------
% expectations

% one edge
must(dataflow_intra_path(startloc_5_11_endloc_5_34_app_slash_views_dot_py, startloc_5_5_endloc_5_8_app_slash_views_dot_py,
     [(startloc_5_11_endloc_5_34_app_slash_views_dot_py, startloc_5_5_endloc_5_8_app_slash_views_dot_py)])).
% three edges
must(dataflow_intra_path(startloc_5_11_endloc_5_34_app_slash_views_dot_py, startloc_7_18_endloc_7_24_app_slash_views_dot_py,
     [(startloc_5_11_endloc_5_34_app_slash_views_dot_py, startloc_5_5_endloc_5_8_app_slash_views_dot_py),
      (startloc_5_5_endloc_5_8_app_slash_views_dot_py, startloc_6_5_endloc_6_11_app_slash_views_dot_py),
      (startloc_6_5_endloc_6_11_app_slash_views_dot_py, startloc_7_18_endloc_7_24_app_slash_views_dot_py)])).
% the shortest path wins ( url -> arg, not url -> target -> arg ), and only one answer
must(findall(P, dataflow_intra_path(startloc_5_5_endloc_5_8_app_slash_views_dot_py, startloc_8_18_endloc_8_21_app_slash_views_dot_py, P),
     [[(startloc_5_5_endloc_5_8_app_slash_views_dot_py, startloc_8_18_endloc_8_21_app_slash_views_dot_py)]])).
% through a loop, without going round it
must(dataflow_intra_path(startloc_10_5_endloc_10_6_app_slash_views_dot_py, startloc_12_11_endloc_12_12_app_slash_views_dot_py,
     [(startloc_10_5_endloc_10_6_app_slash_views_dot_py, startloc_11_5_endloc_11_6_app_slash_views_dot_py),
      (startloc_11_5_endloc_11_6_app_slash_views_dot_py, startloc_12_11_endloc_12_12_app_slash_views_dot_py)])).
% ten edges : exactly at the bound
must(( dataflow_intra_path(startloc_21_5_endloc_21_7_app_slash_views_dot_py, startloc_31_5_endloc_31_8_app_slash_views_dot_py, P), length(P, 10) )).
% the bounded walker honours its budget
must(dataflow_bounded_intra_path(startloc_5_11_endloc_5_34_app_slash_views_dot_py, startloc_7_18_endloc_7_24_app_slash_views_dot_py, 3,
     [startloc_5_11_endloc_5_34_app_slash_views_dot_py], _)).
must_not(dataflow_bounded_intra_path(startloc_5_11_endloc_5_34_app_slash_views_dot_py, startloc_7_18_endloc_7_24_app_slash_views_dot_py, 2,
     [startloc_5_11_endloc_5_34_app_slash_views_dot_py], _)).

% broken chain : x never reaches f( y )
must_not(dataflow_intra_path(startloc_14_9_endloc_14_16_app_slash_views_dot_py, startloc_16_7_endloc_16_8_app_slash_views_dot_py, _)).
% eleven edges : past the bound
must_not(dataflow_intra_path(startloc_20_5_endloc_20_7_app_slash_views_dot_py, startloc_31_5_endloc_31_8_app_slash_views_dot_py, _)).
% edges are directed
must_not(dataflow_intra_path(startloc_7_18_endloc_7_24_app_slash_views_dot_py, startloc_5_11_endloc_5_34_app_slash_views_dot_py, _)).

% arg -> param edges : defined-in-file and defined-in-dir resolution
must(dataflow_inter_edge(startloc_41_14_endloc_41_18_app_slash_views_dot_py, startloc_3_14_endloc_3_17_app_slash_utils_dot_py)).
must(dataflow_inter_edge_from_arg_to_param(startloc_45_15_endloc_45_19_app_slash_views_dot_py, startloc_7_15_endloc_7_16_app_slash_utils_dot_py)).
% arg 1 has no matching param ( log_it has only param 0 )
must_not(dataflow_inter_edge(startloc_49_20_endloc_49_23_app_slash_views_dot_py, _)).

% request.args.get -> name -> run_user( name ) -> cmd -> os.system( cmd )
must(dataflow_inter_path(startloc_40_12_endloc_40_35_app_slash_views_dot_py, startloc_4_15_endloc_4_18_app_slash_utils_dot_py,
     [(startloc_40_12_endloc_40_35_app_slash_views_dot_py, startloc_40_5_endloc_40_9_app_slash_views_dot_py),
      (startloc_40_5_endloc_40_9_app_slash_views_dot_py, startloc_41_14_endloc_41_18_app_slash_views_dot_py),
      (startloc_41_14_endloc_41_18_app_slash_views_dot_py, startloc_3_14_endloc_3_17_app_slash_utils_dot_py),
      (startloc_3_14_endloc_3_17_app_slash_utils_dot_py, startloc_4_15_endloc_4_18_app_slash_utils_dot_py)])).
% request.args.get -> path -> read_file( path ) -> p -> open( p )
must(dataflow_inter_path(startloc_44_12_endloc_44_35_app_slash_views_dot_py, startloc_8_17_endloc_8_18_app_slash_utils_dot_py, _)).
% tag lands in arg 1, which no param receives
must_not(dataflow_inter_path(startloc_48_11_endloc_48_34_app_slash_views_dot_py, startloc_12_19_endloc_12_24_app_slash_utils_dot_py, _)).
% name never flows into read_file
must_not(dataflow_inter_path(startloc_40_12_endloc_40_35_app_slash_views_dot_py, startloc_8_17_endloc_8_18_app_slash_utils_dot_py, _)).

% ruby method : arg i -> param i, by index
must(dataflow_inter_edge(startloc_357_11702_endloc_357_11713_app_slash_controllers_slash_categories_controller_dot_rb,
     startloc_67_1892_endloc_67_1903_app_slash_models_slash_category_user_dot_rb)).
must(dataflow_inter_edge(startloc_358_11747_endloc_358_11765_app_slash_controllers_slash_categories_controller_dot_rb,
     startloc_67_1885_endloc_67_1890_app_slash_models_slash_category_user_dot_rb)).
% params[:category_id].to_i -> category_id -> set_notification_level_for_category( .., category_id ) -> CategoryUser.find( category_id )
must(dataflow_inter_path(startloc_357_11716_endloc_357_11741_app_slash_controllers_slash_categories_controller_dot_rb,
     startloc_68_1915_endloc_68_1960_app_slash_models_slash_category_user_dot_rb, _)).
% arg 2 is not param 1
must_not(dataflow_inter_edge(startloc_357_11702_endloc_357_11713_app_slash_controllers_slash_categories_controller_dot_rb,
     startloc_67_1885_endloc_67_1890_app_slash_models_slash_category_user_dot_rb)).
% an ActiveRecord finder has no 1st party params
must_not(dataflow_inter_edge(startloc_370_25_endloc_370_30_app_slash_controllers_slash_categories_controller_dot_rb, _)).

% ruby : the value avatar_url returns -> the call avatar_url
must(dataflow_inter_edge(startloc_30_658_endloc_30_718_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_9_228_endloc_9_238_app_slash_controllers_slash_slack_uploads_controller_dot_rb)).
% params[:sender_type] -> "#{..}/integrations/slack/#{..}.png" -> ( returned ) -> avatar_url -> redirect_to
must(dataflow_inter_path(startloc_30_692_endloc_30_698_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_9_216_endloc_9_238_app_slash_controllers_slash_slack_uploads_controller_dot_rb,
     [(startloc_30_692_endloc_30_698_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_30_692_endloc_30_712_app_slash_controllers_slash_slack_uploads_controller_dot_rb),
      (startloc_30_692_endloc_30_712_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_30_658_endloc_30_718_app_slash_controllers_slash_slack_uploads_controller_dot_rb),
      (startloc_30_658_endloc_30_718_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_9_228_endloc_9_238_app_slash_controllers_slash_slack_uploads_controller_dot_rb),
      (startloc_9_228_endloc_9_238_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_9_216_endloc_9_238_app_slash_controllers_slash_slack_uploads_controller_dot_rb)])).
% a call of a method the class does not define gets nothing back
must_not(dataflow_inter_edge(_, startloc_7_190_endloc_7_198_app_slash_controllers_slash_slack_uploads_controller_dot_rb)).
must_not(dataflow_inter_path(startloc_30_692_endloc_30_698_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_7_178_endloc_7_198_app_slash_controllers_slash_slack_uploads_controller_dot_rb, _)).
% a return flows to the call, never the other way
must_not(dataflow_inter_edge(startloc_9_228_endloc_9_238_app_slash_controllers_slash_slack_uploads_controller_dot_rb, startloc_30_658_endloc_30_718_app_slash_controllers_slash_slack_uploads_controller_dot_rb)).

% -----------------------------------------------------------------------------
% inter-procedural, the source passed on as is : the arg IS the source
% ( src/Web/Controllers/AccountController.cs )
%
% class AccountController : BaseController
%   public IActionResult Login(string? returnUrl)       :12, returnUrl = 12:30-12:47
%     return RedirectToReturnUrl(returnUrl);            :14, the arg is located at the param
% class BaseController
%   protected IActionResult RedirectToReturnUrl(string? url)   :5, url = 5:49-5:60
%     return Redirect(url);                                    :7
kb_class_def(startloc_3_1_endloc_20_2_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, 'AccountController', 'src/Web/Controllers/AccountController.cs').
kb_class_def(startloc_3_1_endloc_10_2_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, 'BaseController', 'src/Web/Controllers/BaseController.cs').
kb_class_has_1st_party_super(startloc_3_1_endloc_20_2_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, 'BaseController', 'src/Web/Controllers/BaseController.cs').
kb_method_of_class(startloc_12_5_endloc_15_6_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, startloc_3_1_endloc_20_2_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs).
kb_method_has_name(startloc_12_5_endloc_15_6_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, 'Login').
kb_param_i_of_callable(startloc_12_30_endloc_12_47_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, 0, startloc_12_5_endloc_15_6_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs).
kb_call_resolved(startloc_14_16_endloc_14_46_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, 'RedirectToReturnUrl').
kb_called_from(startloc_14_16_endloc_14_46_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, startloc_12_5_endloc_15_6_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs).
kb_arg_i_for_call(startloc_12_30_endloc_12_47_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, 0, startloc_14_16_endloc_14_46_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs).
kb_dataflow_edge(startloc_12_30_endloc_12_47_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, startloc_14_16_endloc_14_46_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs).
kb_method_of_class(startloc_5_5_endloc_8_6_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, startloc_3_1_endloc_10_2_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs).
kb_method_has_name(startloc_5_5_endloc_8_6_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, 'RedirectToReturnUrl').
kb_param_i_of_callable(startloc_5_49_endloc_5_60_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, 0, startloc_5_5_endloc_8_6_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs).
kb_call_resolved(startloc_7_16_endloc_7_29_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, 'Redirect').
kb_arg_i_for_call(startloc_5_49_endloc_5_60_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, 0, startloc_7_16_endloc_7_29_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs).
kb_dataflow_edge(startloc_5_49_endloc_5_60_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, startloc_7_16_endloc_7_29_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs).
% a 2nd param the call does not pass : string? other   5:62-5:75
kb_param_i_of_callable(startloc_5_62_endloc_5_75_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, 1, startloc_5_5_endloc_8_6_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs).

must(dataflow_inter_path(startloc_12_30_endloc_12_47_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, startloc_7_16_endloc_7_29_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, [ (startloc_12_30_endloc_12_47_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, startloc_5_49_endloc_5_60_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs), (startloc_5_49_endloc_5_60_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, startloc_7_16_endloc_7_29_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs) ])).
% the source reaches no param it is not passed to
must_not(dataflow_inter_path(startloc_12_30_endloc_12_47_src_slash_Web_slash_Controllers_slash_AccountController_dot_cs, startloc_5_62_endloc_5_75_src_slash_Web_slash_Controllers_slash_BaseController_dot_cs, _)).

% -----------------------------------------------------------------------------
% inter-procedural, a call on a typed receiver dispatched to the implementor
% ( src/Web/Controllers/ReportsController.cs, src/Services/*.cs )
%
% class ReportsController
%   private readonly IExporter _exporter;
%   public Task Export(string name)                  :8, name = 8:24-8:35
%     return _exporter.SaveAsync(name);              :10, arg = 10:36-10:40
% interface IExporter                                IExporter.cs
%   Task SaveAsync(string name);                     :5, name = 5:20-5:31
% class CsvExporter : IExporter                      CsvExporter.cs
%   public Task SaveAsync(string n)                  :7, n = 7:27-7:35
%     using var w = new StreamWriter(n);             :9, arg = 9:40-9:41
% class PdfExporter                                  PdfExporter.cs ( no IExporter )
%   public Task SaveAsync(string n)                  :4, n = 4:27-4:35
%     File.Delete(n);                                :6, arg = 6:21-6:22
kb_class_def(startloc_3_1_endloc_12_2_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, 'ReportsController', 'src/Web/Controllers/ReportsController.cs').
kb_method_of_class(startloc_8_5_endloc_11_6_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_3_1_endloc_12_2_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs).
kb_method_has_name(startloc_8_5_endloc_11_6_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, 'Export').
kb_param_i_of_callable(startloc_8_24_endloc_8_35_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, 0, startloc_8_5_endloc_11_6_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs).
kb_call_resolved(startloc_10_16_endloc_10_41_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, '<1st-party>[src/Services/IExporter.cs].IExporter.SaveAsync').
kb_call_method_of_1st_party_imported_name(startloc_10_16_endloc_10_41_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, 'SaveAsync', 'IExporter', 'src/Services/IExporter.cs').
kb_called_from(startloc_10_16_endloc_10_41_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_8_5_endloc_11_6_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs).
kb_arg_i_for_call(startloc_10_36_endloc_10_40_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, 0, startloc_10_16_endloc_10_41_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs).
kb_dataflow_edge(startloc_8_24_endloc_8_35_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_10_36_endloc_10_40_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs).

kb_class_def(startloc_3_1_endloc_6_2_src_slash_Services_slash_IExporter_dot_cs, 'IExporter', 'src/Services/IExporter.cs').
kb_method_of_class(startloc_5_5_endloc_5_33_src_slash_Services_slash_IExporter_dot_cs, startloc_3_1_endloc_6_2_src_slash_Services_slash_IExporter_dot_cs).
kb_method_has_name(startloc_5_5_endloc_5_33_src_slash_Services_slash_IExporter_dot_cs, 'SaveAsync').
kb_param_i_of_callable(startloc_5_20_endloc_5_31_src_slash_Services_slash_IExporter_dot_cs, 0, startloc_5_5_endloc_5_33_src_slash_Services_slash_IExporter_dot_cs).

kb_class_def(startloc_5_1_endloc_12_2_src_slash_Services_slash_CsvExporter_dot_cs, 'CsvExporter', 'src/Services/CsvExporter.cs').
kb_class_has_1st_party_super(startloc_5_1_endloc_12_2_src_slash_Services_slash_CsvExporter_dot_cs, 'IExporter', 'src/Services/IExporter.cs').
kb_method_of_class(startloc_7_5_endloc_11_6_src_slash_Services_slash_CsvExporter_dot_cs, startloc_5_1_endloc_12_2_src_slash_Services_slash_CsvExporter_dot_cs).
kb_method_has_name(startloc_7_5_endloc_11_6_src_slash_Services_slash_CsvExporter_dot_cs, 'SaveAsync').
kb_param_i_of_callable(startloc_7_27_endloc_7_35_src_slash_Services_slash_CsvExporter_dot_cs, 0, startloc_7_5_endloc_11_6_src_slash_Services_slash_CsvExporter_dot_cs).
kb_call_resolved(startloc_9_23_endloc_9_42_src_slash_Services_slash_CsvExporter_dot_cs, 'StreamWriter').
kb_arg_i_for_call(startloc_9_40_endloc_9_41_src_slash_Services_slash_CsvExporter_dot_cs, 0, startloc_9_23_endloc_9_42_src_slash_Services_slash_CsvExporter_dot_cs).
kb_dataflow_edge(startloc_7_27_endloc_7_35_src_slash_Services_slash_CsvExporter_dot_cs, startloc_9_40_endloc_9_41_src_slash_Services_slash_CsvExporter_dot_cs).
kb_dataflow_edge(startloc_9_40_endloc_9_41_src_slash_Services_slash_CsvExporter_dot_cs, startloc_9_23_endloc_9_42_src_slash_Services_slash_CsvExporter_dot_cs).

kb_class_def(startloc_2_1_endloc_8_2_src_slash_Services_slash_PdfExporter_dot_cs, 'PdfExporter', 'src/Services/PdfExporter.cs').
kb_method_of_class(startloc_4_5_endloc_7_6_src_slash_Services_slash_PdfExporter_dot_cs, startloc_2_1_endloc_8_2_src_slash_Services_slash_PdfExporter_dot_cs).
kb_method_has_name(startloc_4_5_endloc_7_6_src_slash_Services_slash_PdfExporter_dot_cs, 'SaveAsync').
kb_param_i_of_callable(startloc_4_27_endloc_4_35_src_slash_Services_slash_PdfExporter_dot_cs, 0, startloc_4_5_endloc_7_6_src_slash_Services_slash_PdfExporter_dot_cs).
kb_dataflow_edge(startloc_4_27_endloc_4_35_src_slash_Services_slash_PdfExporter_dot_cs, startloc_6_21_endloc_6_22_src_slash_Services_slash_PdfExporter_dot_cs).

% the arg reaches the implementor's param, and the interface's own
must(dataflow_arg_to_param(startloc_10_36_endloc_10_40_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_7_27_endloc_7_35_src_slash_Services_slash_CsvExporter_dot_cs)).
must(dataflow_arg_to_param(startloc_10_36_endloc_10_40_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_5_20_endloc_5_31_src_slash_Services_slash_IExporter_dot_cs)).
% name -> _exporter.SaveAsync( name ) -> n -> new StreamWriter( n )
must(dataflow_inter_path(startloc_8_24_endloc_8_35_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_9_23_endloc_9_42_src_slash_Services_slash_CsvExporter_dot_cs,
     [(startloc_8_24_endloc_8_35_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_10_36_endloc_10_40_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs),
      (startloc_10_36_endloc_10_40_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_7_27_endloc_7_35_src_slash_Services_slash_CsvExporter_dot_cs),
      (startloc_7_27_endloc_7_35_src_slash_Services_slash_CsvExporter_dot_cs, startloc_9_40_endloc_9_41_src_slash_Services_slash_CsvExporter_dot_cs),
      (startloc_9_40_endloc_9_41_src_slash_Services_slash_CsvExporter_dot_cs, startloc_9_23_endloc_9_42_src_slash_Services_slash_CsvExporter_dot_cs)])).
% a same named method of a class outside the receiver's tree is no callee
must_not(dataflow_arg_to_param(startloc_10_36_endloc_10_40_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_4_27_endloc_4_35_src_slash_Services_slash_PdfExporter_dot_cs)).
must_not(dataflow_inter_path(startloc_8_24_endloc_8_35_src_slash_Web_slash_Controllers_slash_ReportsController_dot_cs, startloc_6_21_endloc_6_22_src_slash_Services_slash_PdfExporter_dot_cs, _)).

% ---------------------------------------------------------------------------
% two arg -> param hops : app/batch.py
%
%  1  def post( request ):
%  2      items = request.items
%  3      return export( key, items )          hop 1 : items -> export( _, items )
%  6  def export( key, items ):
%  7      return Response( render( items ) )   hop 2 : items passed as is -> render( items )
% 10  def render( items ):
% 11      for item in items:                   item = <dhscanner-instrumentation>[iterate-over]( items )
% 12          requests.get( item['href'] )
kb_func_def(startloc_1_1_endloc_3_30_app_slash_batch_dot_py, post, 'app/batch.py', app).
kb_param_i_of_callable(startloc_1_9_endloc_1_16_app_slash_batch_dot_py, 0, startloc_1_1_endloc_3_30_app_slash_batch_dot_py).
kb_dataflow_edge(startloc_1_9_endloc_1_16_app_slash_batch_dot_py, startloc_2_13_endloc_2_26_app_slash_batch_dot_py).
kb_dataflow_edge(startloc_2_13_endloc_2_26_app_slash_batch_dot_py, startloc_2_5_endloc_2_10_app_slash_batch_dot_py).
kb_call_1st_party_func_defined_in_file(startloc_3_12_endloc_3_30_app_slash_batch_dot_py, export, 'app/batch.py').
kb_arg_i_for_call(startloc_3_19_endloc_3_22_app_slash_batch_dot_py, 0, startloc_3_12_endloc_3_30_app_slash_batch_dot_py).
kb_arg_i_for_call(startloc_2_5_endloc_2_10_app_slash_batch_dot_py, 1, startloc_3_12_endloc_3_30_app_slash_batch_dot_py).

kb_func_def(startloc_6_1_endloc_7_40_app_slash_batch_dot_py, export, 'app/batch.py', app).
kb_param_i_of_callable(startloc_6_12_endloc_6_15_app_slash_batch_dot_py, 0, startloc_6_1_endloc_7_40_app_slash_batch_dot_py).
kb_param_i_of_callable(startloc_6_17_endloc_6_22_app_slash_batch_dot_py, 1, startloc_6_1_endloc_7_40_app_slash_batch_dot_py).
kb_call_1st_party_func_defined_in_file(startloc_7_21_endloc_7_34_app_slash_batch_dot_py, render, 'app/batch.py').
kb_arg_i_for_call(startloc_6_17_endloc_6_22_app_slash_batch_dot_py, 0, startloc_7_21_endloc_7_34_app_slash_batch_dot_py).

kb_func_def(startloc_10_1_endloc_12_40_app_slash_batch_dot_py, render, 'app/batch.py', app).
kb_param_i_of_callable(startloc_10_12_endloc_10_17_app_slash_batch_dot_py, 0, startloc_10_1_endloc_12_40_app_slash_batch_dot_py).
kb_dataflow_edge(startloc_10_12_endloc_10_17_app_slash_batch_dot_py, startloc_11_5_endloc_12_40_app_slash_batch_dot_py).
kb_dataflow_edge(startloc_11_5_endloc_12_40_app_slash_batch_dot_py, startloc_11_9_endloc_11_13_app_slash_batch_dot_py).
kb_dataflow_edge(startloc_11_9_endloc_11_13_app_slash_batch_dot_py, startloc_12_22_endloc_12_33_app_slash_batch_dot_py).
kb_dataflow_edge(startloc_12_22_endloc_12_33_app_slash_batch_dot_py, startloc_12_9_endloc_12_34_app_slash_batch_dot_py).

% request -> items -> export( _, items ) -> items -> render( items ) -> items -> item -> item['href'] -> requests.get
must(dataflow_inter_path(startloc_1_9_endloc_1_16_app_slash_batch_dot_py, startloc_12_9_endloc_12_34_app_slash_batch_dot_py,
     [(startloc_1_9_endloc_1_16_app_slash_batch_dot_py, startloc_2_13_endloc_2_26_app_slash_batch_dot_py),
      (startloc_2_13_endloc_2_26_app_slash_batch_dot_py, startloc_2_5_endloc_2_10_app_slash_batch_dot_py),
      (startloc_2_5_endloc_2_10_app_slash_batch_dot_py, startloc_6_17_endloc_6_22_app_slash_batch_dot_py),
      (startloc_6_17_endloc_6_22_app_slash_batch_dot_py, startloc_10_12_endloc_10_17_app_slash_batch_dot_py),
      (startloc_10_12_endloc_10_17_app_slash_batch_dot_py, startloc_11_5_endloc_12_40_app_slash_batch_dot_py),
      (startloc_11_5_endloc_12_40_app_slash_batch_dot_py, startloc_11_9_endloc_11_13_app_slash_batch_dot_py),
      (startloc_11_9_endloc_11_13_app_slash_batch_dot_py, startloc_12_22_endloc_12_33_app_slash_batch_dot_py),
      (startloc_12_22_endloc_12_33_app_slash_batch_dot_py, startloc_12_9_endloc_12_34_app_slash_batch_dot_py)])).
% key ( arg 0 of export ) never reaches render( items )
must_not(dataflow_inter_path(startloc_6_12_endloc_6_15_app_slash_batch_dot_py, startloc_12_9_endloc_12_34_app_slash_batch_dot_py, _)).
% a single answer, the shortest
must(findall(P, dataflow_inter_path(startloc_1_9_endloc_1_16_app_slash_batch_dot_py, startloc_12_9_endloc_12_34_app_slash_batch_dot_py, P), [_])).
% reach : U itself first, with no edges
must(( dataflow_reach(startloc_10_12_endloc_10_17_app_slash_batch_dot_py, 10, [First|_]), First == startloc_10_12_endloc_10_17_app_slash_batch_dot_py-[] )).

% -----------------------------------------------------------------------------
% a service locator : src/controllers/order.ts gets its service from a registry
%
%     const orders = lookup( 'order' );    1st party ( src/utils/index.ts ), :5
%     orders.place( item );                    :6 , item arg 0
%     orders.cancel( item );                   :7 , cancel defined twice in the repo
%     lib( 'x' ).place( item );                :8 , lib is 3rd party
kb_call_1st_party_func_defined_in_file(startloc_5_18_endloc_5_37_src_slash_controllers_slash_order_dot_ts, 'lookup', 'src/utils/index.ts').
kb_call_method_of_return_value(startloc_6_3_endloc_6_23_src_slash_controllers_slash_order_dot_ts, 'place', startloc_5_18_endloc_5_37_src_slash_controllers_slash_order_dot_ts).
kb_arg_i_for_call(startloc_6_16_endloc_6_20_src_slash_controllers_slash_order_dot_ts, 0, startloc_6_3_endloc_6_23_src_slash_controllers_slash_order_dot_ts).
kb_call_method_of_return_value(startloc_7_3_endloc_7_24_src_slash_controllers_slash_order_dot_ts, 'cancel', startloc_5_18_endloc_5_37_src_slash_controllers_slash_order_dot_ts).
kb_arg_i_for_call(startloc_7_17_endloc_7_21_src_slash_controllers_slash_order_dot_ts, 0, startloc_7_3_endloc_7_24_src_slash_controllers_slash_order_dot_ts).
kb_call_resolved(startloc_8_3_endloc_8_13_src_slash_controllers_slash_order_dot_ts, 'lib').
kb_call_method_of_return_value(startloc_8_3_endloc_8_26_src_slash_controllers_slash_order_dot_ts, 'place', startloc_8_3_endloc_8_13_src_slash_controllers_slash_order_dot_ts).
kb_arg_i_for_call(startloc_8_20_endloc_8_24_src_slash_controllers_slash_order_dot_ts, 0, startloc_8_3_endloc_8_26_src_slash_controllers_slash_order_dot_ts).
% src/services/order.ts : const place = async ( item ) => { ... } , const cancel = ( item ) => { ... }
kb_func_def(startloc_3_15_endloc_9_2_src_slash_services_slash_order_dot_ts, 'place', 'src/services/order.ts', 'src/services').
kb_param_i_of_callable(startloc_3_29_endloc_3_33_src_slash_services_slash_order_dot_ts, 0, startloc_3_15_endloc_9_2_src_slash_services_slash_order_dot_ts).
kb_func_def(startloc_11_16_endloc_13_2_src_slash_services_slash_order_dot_ts, 'cancel', 'src/services/order.ts', 'src/services').
kb_func_def(startloc_4_16_endloc_6_2_src_slash_services_slash_refund_dot_ts, 'cancel', 'src/services/refund.ts', 'src/services').

% orders.place( item ) : the one place in the repo, item into its param
must(dataflow_inter_callee(startloc_6_3_endloc_6_23_src_slash_controllers_slash_order_dot_ts, startloc_3_15_endloc_9_2_src_slash_services_slash_order_dot_ts)).
must(dataflow_arg_to_param(startloc_6_16_endloc_6_20_src_slash_controllers_slash_order_dot_ts, startloc_3_29_endloc_3_33_src_slash_services_slash_order_dot_ts)).
% orders.cancel( item ) : two cancel, no guess
must_not(dataflow_inter_callee(startloc_7_3_endloc_7_24_src_slash_controllers_slash_order_dot_ts, _)).
% lib( 'x' ).place( item ) : not a 1st party locator
must_not(dataflow_inter_callee(startloc_8_3_endloc_8_26_src_slash_controllers_slash_order_dot_ts, _)).

% -----------------------------------------------------------------------------
% a python method hop : the receiver is an explicit param 0 named self, the
% call's args leave it out ( app/hops.py )
%
%     class Hop:                                         :1
%         def _send( self, plugin, options, body ):      :2
%             requests.get( options['url'] )
%         @staticmethod
%         def _plain( plugin, options ):                 :5
%             requests.get( options['url'] )
%         def post( self, request ):
%             options = request.data
%             self._send( None, options, {} )            :9  , options = arg 1
%             self._plain( None, options )               :10 , options = arg 1
kb_method_of_class(startloc_2_5_endloc_3_37_app_slash_hops_dot_py, startloc_1_1_endloc_10_35_app_slash_hops_dot_py).
kb_method_has_name(startloc_2_5_endloc_3_37_app_slash_hops_dot_py, '_send').
kb_param_i_of_callable(startloc_2_15_endloc_2_19_app_slash_hops_dot_py, 0, startloc_2_5_endloc_3_37_app_slash_hops_dot_py).
kb_param_i_of_callable(startloc_2_21_endloc_2_27_app_slash_hops_dot_py, 1, startloc_2_5_endloc_3_37_app_slash_hops_dot_py).
kb_param_i_of_callable(startloc_2_29_endloc_2_36_app_slash_hops_dot_py, 2, startloc_2_5_endloc_3_37_app_slash_hops_dot_py).
kb_param_i_of_callable(startloc_2_38_endloc_2_42_app_slash_hops_dot_py, 3, startloc_2_5_endloc_3_37_app_slash_hops_dot_py).
kb_param_has_name(startloc_2_15_endloc_2_19_app_slash_hops_dot_py, self).
kb_param_has_name(startloc_2_21_endloc_2_27_app_slash_hops_dot_py, plugin).
kb_param_has_name(startloc_2_29_endloc_2_36_app_slash_hops_dot_py, options).
kb_param_has_name(startloc_2_38_endloc_2_42_app_slash_hops_dot_py, body).
kb_method_of_class(startloc_4_5_endloc_6_37_app_slash_hops_dot_py, startloc_1_1_endloc_10_35_app_slash_hops_dot_py).
kb_method_has_name(startloc_4_5_endloc_6_37_app_slash_hops_dot_py, '_plain').
kb_param_i_of_callable(startloc_5_17_endloc_5_23_app_slash_hops_dot_py, 0, startloc_4_5_endloc_6_37_app_slash_hops_dot_py).
kb_param_i_of_callable(startloc_5_25_endloc_5_32_app_slash_hops_dot_py, 1, startloc_4_5_endloc_6_37_app_slash_hops_dot_py).
kb_param_has_name(startloc_5_17_endloc_5_23_app_slash_hops_dot_py, plugin).
kb_param_has_name(startloc_5_25_endloc_5_32_app_slash_hops_dot_py, options).
kb_call_method_of_class(startloc_9_9_endloc_9_38_app_slash_hops_dot_py, '_send', startloc_1_1_endloc_10_35_app_slash_hops_dot_py).
kb_arg_i_for_call(startloc_9_20_endloc_9_24_app_slash_hops_dot_py, 0, startloc_9_9_endloc_9_38_app_slash_hops_dot_py).
kb_arg_i_for_call(startloc_9_26_endloc_9_33_app_slash_hops_dot_py, 1, startloc_9_9_endloc_9_38_app_slash_hops_dot_py).
kb_arg_i_for_call(startloc_9_35_endloc_9_37_app_slash_hops_dot_py, 2, startloc_9_9_endloc_9_38_app_slash_hops_dot_py).
kb_call_method_of_class(startloc_10_9_endloc_10_35_app_slash_hops_dot_py, '_plain', startloc_1_1_endloc_10_35_app_slash_hops_dot_py).
kb_arg_i_for_call(startloc_10_21_endloc_10_25_app_slash_hops_dot_py, 0, startloc_10_9_endloc_10_35_app_slash_hops_dot_py).
kb_arg_i_for_call(startloc_10_27_endloc_10_34_app_slash_hops_dot_py, 1, startloc_10_9_endloc_10_35_app_slash_hops_dot_py).

% self._send( None, options, {} ) : options into options ( param 2 ), not plugin ( param 1 )
must(dataflow_arg_to_param(startloc_9_26_endloc_9_33_app_slash_hops_dot_py, startloc_2_29_endloc_2_36_app_slash_hops_dot_py)).
must_not(dataflow_arg_to_param(startloc_9_26_endloc_9_33_app_slash_hops_dot_py, startloc_2_21_endloc_2_27_app_slash_hops_dot_py)).
must(dataflow_inter_edge_from_arg_to_param(startloc_9_26_endloc_9_33_app_slash_hops_dot_py, startloc_2_29_endloc_2_36_app_slash_hops_dot_py)).
must_not(dataflow_inter_edge_from_arg_to_param(startloc_9_26_endloc_9_33_app_slash_hops_dot_py, startloc_2_21_endloc_2_27_app_slash_hops_dot_py)).
% None ( arg 0 ) into plugin ( param 1 ), never into self
must(dataflow_arg_to_param(startloc_9_20_endloc_9_24_app_slash_hops_dot_py, startloc_2_21_endloc_2_27_app_slash_hops_dot_py)).
must_not(dataflow_arg_to_param(_, startloc_2_15_endloc_2_19_app_slash_hops_dot_py)).
% a @staticmethod, no self param : args map as is
must(dataflow_arg_to_param(startloc_10_27_endloc_10_34_app_slash_hops_dot_py, startloc_5_25_endloc_5_32_app_slash_hops_dot_py)).
must_not(dataflow_arg_to_param(startloc_10_27_endloc_10_34_app_slash_hops_dot_py, startloc_5_17_endloc_5_23_app_slash_hops_dot_py)).

% -----------------------------------------------------------------------------
% a lambda's returned value reaches the calls of the variable holding it,
% store/read.go
%
%     get := func( f func( io.Reader ) Key ) Key {   lambda ( :3 )
%         r := open( name )                          ( :4 )
%         return f( r )                              returned ( :5 )
%     }
%     k := get( parse )                              ( :7 )
%     load( k )                                      ( :8 )

kb_callable_returns_value(startloc_3_9_endloc_3_13_store_slash_read_dot_go, startloc_5_10_endloc_5_14_store_slash_read_dot_go).
% get := func ..                       ( lambda -> get )
kb_dataflow_edge(startloc_3_9_endloc_3_13_store_slash_read_dot_go, startloc_3_2_endloc_3_5_store_slash_read_dot_go).
% r := open( name ) ; f( r )           ( r -> returned )
kb_dataflow_edge(startloc_4_3_endloc_4_4_store_slash_read_dot_go, startloc_5_10_endloc_5_14_store_slash_read_dot_go).
% get( parse )                         ( callee get -> call -> k )
kb_dataflow_edge(startloc_3_2_endloc_3_5_store_slash_read_dot_go, startloc_7_7_endloc_7_17_store_slash_read_dot_go).
kb_dataflow_edge(startloc_7_7_endloc_7_17_store_slash_read_dot_go, startloc_7_2_endloc_7_3_store_slash_read_dot_go).
% load( k )
kb_dataflow_edge(startloc_7_2_endloc_7_3_store_slash_read_dot_go, startloc_8_7_endloc_8_8_store_slash_read_dot_go).
% a named function returns too, but is no value : func helper() { return r }
kb_callable_returns_value(startloc_10_6_endloc_10_12_store_slash_read_dot_go, startloc_11_9_endloc_11_10_store_slash_read_dot_go).

must(dataflow_edge(startloc_5_10_endloc_5_14_store_slash_read_dot_go, startloc_3_9_endloc_3_13_store_slash_read_dot_go)).
must(dataflow_intra_path(startloc_4_3_endloc_4_4_store_slash_read_dot_go, startloc_8_7_endloc_8_8_store_slash_read_dot_go, _)).
must_not(dataflow_edge(startloc_11_9_endloc_11_10_store_slash_read_dot_go, startloc_10_6_endloc_10_12_store_slash_read_dot_go)).

% -----------------------------------------------------------------------------
% a go method hop : the parser names the receiver `self`, param 0, the call's
% args leave it out, as a python method ( store/put.go )
%
%     type Store struct{}                                 :1
%     func ( s *Store ) Put( key string, body []byte ) {  :2 , key = param 1
%         os.WriteFile( key, body, 0o600 )
%     }
%     func ( s *Store ) Save( r *http.Request ) {
%         key := r.FormValue( "key" )
%         s.Put( key, nil )                               :7 , key = arg 0
%     }
kb_method_of_class(startloc_2_1_endloc_4_2_store_slash_put_dot_go, startloc_1_6_endloc_1_21_store_slash_put_dot_go).
kb_method_has_name(startloc_2_1_endloc_4_2_store_slash_put_dot_go, 'Put').
kb_param_i_of_callable(startloc_2_8_endloc_2_9_store_slash_put_dot_go, 0, startloc_2_1_endloc_4_2_store_slash_put_dot_go).
kb_param_i_of_callable(startloc_2_24_endloc_2_27_store_slash_put_dot_go, 1, startloc_2_1_endloc_4_2_store_slash_put_dot_go).
kb_param_i_of_callable(startloc_2_36_endloc_2_40_store_slash_put_dot_go, 2, startloc_2_1_endloc_4_2_store_slash_put_dot_go).
kb_param_has_name(startloc_2_8_endloc_2_9_store_slash_put_dot_go, self).
kb_param_has_name(startloc_2_24_endloc_2_27_store_slash_put_dot_go, key).
kb_param_has_name(startloc_2_36_endloc_2_40_store_slash_put_dot_go, body).
kb_call_method_of_class(startloc_7_2_endloc_7_19_store_slash_put_dot_go, 'Put', startloc_1_6_endloc_1_21_store_slash_put_dot_go).
kb_arg_i_for_call(startloc_7_9_endloc_7_12_store_slash_put_dot_go, 0, startloc_7_2_endloc_7_19_store_slash_put_dot_go).
kb_arg_i_for_call(startloc_7_14_endloc_7_17_store_slash_put_dot_go, 1, startloc_7_2_endloc_7_19_store_slash_put_dot_go).

% s.Put( key, nil ) : key into key ( param 1 ), nil into body ( param 2 ), nothing into self
must(dataflow_arg_to_param(startloc_7_9_endloc_7_12_store_slash_put_dot_go, startloc_2_24_endloc_2_27_store_slash_put_dot_go)).
must(dataflow_arg_to_param(startloc_7_14_endloc_7_17_store_slash_put_dot_go, startloc_2_36_endloc_2_40_store_slash_put_dot_go)).
must_not(dataflow_arg_to_param(_, startloc_2_8_endloc_2_9_store_slash_put_dot_go)).

% -----------------------------------------------------------------------------
% four calls deep : app/jobs.py
%
%  1  def handle( request ):
%  2      queue( request.name )        call 1
%  4  def queue( n ):
%  5      plan( n )                    call 2
%  7  def plan( n ):
%  8      run( n )                     call 3
% 10  def run( n ):
% 11      subprocess.call( n )         call 4 , V = n
kb_func_def(startloc_4_1_endloc_5_14_app_slash_jobs_dot_py, queue, 'app/jobs.py', app).
kb_func_def(startloc_7_1_endloc_8_13_app_slash_jobs_dot_py, plan, 'app/jobs.py', app).
kb_func_def(startloc_10_1_endloc_11_24_app_slash_jobs_dot_py, run, 'app/jobs.py', app).
kb_param_i_of_callable(startloc_4_11_endloc_4_12_app_slash_jobs_dot_py, 0, startloc_4_1_endloc_5_14_app_slash_jobs_dot_py).
kb_param_i_of_callable(startloc_7_10_endloc_7_11_app_slash_jobs_dot_py, 0, startloc_7_1_endloc_8_13_app_slash_jobs_dot_py).
kb_param_i_of_callable(startloc_10_9_endloc_10_10_app_slash_jobs_dot_py, 0, startloc_10_1_endloc_11_24_app_slash_jobs_dot_py).
% request -> request.name , an arg of queue( .. )
kb_dataflow_edge(startloc_1_12_endloc_1_19_app_slash_jobs_dot_py, startloc_2_11_endloc_2_23_app_slash_jobs_dot_py).
kb_call_1st_party_func_defined_in_file(startloc_2_5_endloc_2_24_app_slash_jobs_dot_py, queue, 'app/jobs.py').
kb_arg_i_for_call(startloc_2_11_endloc_2_23_app_slash_jobs_dot_py, 0, startloc_2_5_endloc_2_24_app_slash_jobs_dot_py).
kb_call_1st_party_func_defined_in_file(startloc_5_5_endloc_5_14_app_slash_jobs_dot_py, plan, 'app/jobs.py').
kb_arg_i_for_call(startloc_4_11_endloc_4_12_app_slash_jobs_dot_py, 0, startloc_5_5_endloc_5_14_app_slash_jobs_dot_py).
kb_call_1st_party_func_defined_in_file(startloc_8_5_endloc_8_13_app_slash_jobs_dot_py, run, 'app/jobs.py').
kb_arg_i_for_call(startloc_7_10_endloc_7_11_app_slash_jobs_dot_py, 0, startloc_8_5_endloc_8_13_app_slash_jobs_dot_py).
kb_dataflow_edge(startloc_10_9_endloc_10_10_app_slash_jobs_dot_py, startloc_11_21_endloc_11_22_app_slash_jobs_dot_py).

% request -> request.name -> queue n -> plan n -> run n -> subprocess.call( n ) : three calls crossed
must(dataflow_inter_path(startloc_1_12_endloc_1_19_app_slash_jobs_dot_py, startloc_11_21_endloc_11_22_app_slash_jobs_dot_py,
     [(startloc_1_12_endloc_1_19_app_slash_jobs_dot_py, startloc_2_11_endloc_2_23_app_slash_jobs_dot_py),
      (startloc_2_11_endloc_2_23_app_slash_jobs_dot_py, startloc_4_11_endloc_4_12_app_slash_jobs_dot_py),
      (startloc_4_11_endloc_4_12_app_slash_jobs_dot_py, startloc_7_10_endloc_7_11_app_slash_jobs_dot_py),
      (startloc_7_10_endloc_7_11_app_slash_jobs_dot_py, startloc_10_9_endloc_10_10_app_slash_jobs_dot_py),
      (startloc_10_9_endloc_10_10_app_slash_jobs_dot_py, startloc_11_21_endloc_11_22_app_slash_jobs_dot_py)])).
% directed : the sink does not reach back to the request
must_not(dataflow_inter_path(startloc_11_21_endloc_11_22_app_slash_jobs_dot_py, startloc_1_12_endloc_1_19_app_slash_jobs_dot_py, _)).
