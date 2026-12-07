% fixture : callgraph/golang/dispatch.pl

% -----------------------------------------------------------------------------
% notify/notify.go
%
%   type Sender interface {                              :3
%       Send( to string ) error                          :4
%       Close() error                                    :5
%   }
%   type Mailer struct{}                                 :8
%   func ( m *Mailer ) Ping() error { .. }               :9
%
% notify/smtp.go ( implements Sender )
%
%   type smtpSender struct{}                             :3
%   func ( s *smtpSender ) Send( to string ) error { .. } :5
%   func ( s *smtpSender ) Close() error { .. }          :9
%
% notify/log.go ( Send only : not a Sender )
%
%   type logSender struct{}                              :3
%   func ( l *logSender ) Send( to string ) error { .. }  :5
%
% app/welcome.go
%
%   type Service struct {                                :5
%       sender notify.Sender
%       mailer notify.Mailer
%   }
%   func ( s *Service ) Welcome( to string ) {           :9
%       s.sender.Send( to )                              :10
%       s.mailer.Ping()                                  :11
%   }

% interface Sender
kb_class_def(startloc_3_6_endloc_3_12_notify_slash_notify_dot_go, 'Sender', 'notify/notify.go').
kb_class_defined_in_dir(startloc_3_6_endloc_3_12_notify_slash_notify_dot_go, 'notify').
kb_method_of_class(startloc_4_2_endloc_4_6_notify_slash_notify_dot_go, startloc_3_6_endloc_3_12_notify_slash_notify_dot_go).
kb_method_has_name(startloc_4_2_endloc_4_6_notify_slash_notify_dot_go, 'Send').
kb_callable_source_body_length(startloc_4_2_endloc_4_6_notify_slash_notify_dot_go, 0).
kb_method_of_class(startloc_5_2_endloc_5_7_notify_slash_notify_dot_go, startloc_3_6_endloc_3_12_notify_slash_notify_dot_go).
kb_method_has_name(startloc_5_2_endloc_5_7_notify_slash_notify_dot_go, 'Close').
kb_callable_source_body_length(startloc_5_2_endloc_5_7_notify_slash_notify_dot_go, 0).

% struct Mailer
kb_class_def(startloc_8_6_endloc_8_12_notify_slash_notify_dot_go, 'Mailer', 'notify/notify.go').
kb_class_defined_in_dir(startloc_8_6_endloc_8_12_notify_slash_notify_dot_go, 'notify').
kb_method_of_class(startloc_9_20_endloc_9_24_notify_slash_notify_dot_go, startloc_8_6_endloc_8_12_notify_slash_notify_dot_go).
kb_method_has_name(startloc_9_20_endloc_9_24_notify_slash_notify_dot_go, 'Ping').
kb_param_i_of_callable(startloc_9_7_endloc_9_8_notify_slash_notify_dot_go, 0, startloc_9_20_endloc_9_24_notify_slash_notify_dot_go).
kb_param_has_name(startloc_9_7_endloc_9_8_notify_slash_notify_dot_go, self).
kb_callable_source_body_length(startloc_9_20_endloc_9_24_notify_slash_notify_dot_go, 1).

% struct smtpSender
kb_class_def(startloc_3_6_endloc_3_16_notify_slash_smtp_dot_go, 'smtpSender', 'notify/smtp.go').
kb_class_defined_in_dir(startloc_3_6_endloc_3_16_notify_slash_smtp_dot_go, 'notify').
kb_method_of_class(startloc_5_24_endloc_5_28_notify_slash_smtp_dot_go, startloc_3_6_endloc_3_16_notify_slash_smtp_dot_go).
kb_method_has_name(startloc_5_24_endloc_5_28_notify_slash_smtp_dot_go, 'Send').
kb_param_i_of_callable(startloc_5_7_endloc_5_8_notify_slash_smtp_dot_go, 0, startloc_5_24_endloc_5_28_notify_slash_smtp_dot_go).
kb_param_has_name(startloc_5_7_endloc_5_8_notify_slash_smtp_dot_go, self).
kb_param_i_of_callable(startloc_5_30_endloc_5_32_notify_slash_smtp_dot_go, 1, startloc_5_24_endloc_5_28_notify_slash_smtp_dot_go).
kb_param_has_name(startloc_5_30_endloc_5_32_notify_slash_smtp_dot_go, to).
kb_callable_source_body_length(startloc_5_24_endloc_5_28_notify_slash_smtp_dot_go, 3).
kb_method_of_class(startloc_9_24_endloc_9_29_notify_slash_smtp_dot_go, startloc_3_6_endloc_3_16_notify_slash_smtp_dot_go).
kb_method_has_name(startloc_9_24_endloc_9_29_notify_slash_smtp_dot_go, 'Close').
kb_param_i_of_callable(startloc_9_7_endloc_9_8_notify_slash_smtp_dot_go, 0, startloc_9_24_endloc_9_29_notify_slash_smtp_dot_go).
kb_param_has_name(startloc_9_7_endloc_9_8_notify_slash_smtp_dot_go, self).
kb_callable_source_body_length(startloc_9_24_endloc_9_29_notify_slash_smtp_dot_go, 1).

% struct logSender ( no Close )
kb_class_def(startloc_3_6_endloc_3_15_notify_slash_log_dot_go, 'logSender', 'notify/log.go').
kb_class_defined_in_dir(startloc_3_6_endloc_3_15_notify_slash_log_dot_go, 'notify').
kb_method_of_class(startloc_5_23_endloc_5_27_notify_slash_log_dot_go, startloc_3_6_endloc_3_15_notify_slash_log_dot_go).
kb_method_has_name(startloc_5_23_endloc_5_27_notify_slash_log_dot_go, 'Send').
kb_param_i_of_callable(startloc_5_7_endloc_5_8_notify_slash_log_dot_go, 0, startloc_5_23_endloc_5_27_notify_slash_log_dot_go).
kb_param_has_name(startloc_5_7_endloc_5_8_notify_slash_log_dot_go, self).
kb_callable_source_body_length(startloc_5_23_endloc_5_27_notify_slash_log_dot_go, 1).

% func ( s *Service ) Welcome( to string )
kb_method_has_name(startloc_9_21_endloc_9_28_app_slash_welcome_dot_go, 'Welcome').
kb_param_i_of_callable(startloc_9_29_endloc_9_31_app_slash_welcome_dot_go, 1, startloc_9_21_endloc_9_28_app_slash_welcome_dot_go).
% s.sender.Send( to )
kb_call_method_of_1st_party_dir_name(startloc_10_2_endloc_10_21_app_slash_welcome_dot_go, 'Send', 'Sender', 'notify').
kb_called_from(startloc_10_2_endloc_10_21_app_slash_welcome_dot_go, startloc_9_21_endloc_9_28_app_slash_welcome_dot_go).
kb_arg_i_for_call(startloc_10_16_endloc_10_18_app_slash_welcome_dot_go, 0, startloc_10_2_endloc_10_21_app_slash_welcome_dot_go).
% s.mailer.Ping()
kb_call_method_of_1st_party_dir_name(startloc_11_2_endloc_11_17_app_slash_welcome_dot_go, 'Ping', 'Mailer', 'notify').
kb_called_from(startloc_11_2_endloc_11_17_app_slash_welcome_dot_go, startloc_9_21_endloc_9_28_app_slash_welcome_dot_go).

% an interface : methods with no body and no param
must(callgraph_golang_interface(startloc_3_6_endloc_3_12_notify_slash_notify_dot_go)).
must_not(callgraph_golang_interface(startloc_3_6_endloc_3_16_notify_slash_smtp_dot_go)).
% smtpSender has Send and Close : implements Sender ; logSender lacks Close
must(callgraph_golang_implements(startloc_3_6_endloc_3_16_notify_slash_smtp_dot_go, startloc_3_6_endloc_3_12_notify_slash_notify_dot_go)).
must_not(callgraph_golang_implements(startloc_3_6_endloc_3_15_notify_slash_log_dot_go, startloc_3_6_endloc_3_12_notify_slash_notify_dot_go)).
% s.sender.Send( to ) : the implementor's Send, not the interface's ( no body ), not logSender's
must(callgraph_golang_callee(startloc_10_2_endloc_10_21_app_slash_welcome_dot_go, startloc_5_24_endloc_5_28_notify_slash_smtp_dot_go)).
must_not(callgraph_golang_callee(startloc_10_2_endloc_10_21_app_slash_welcome_dot_go, startloc_4_2_endloc_4_6_notify_slash_notify_dot_go)).
must_not(callgraph_golang_callee(startloc_10_2_endloc_10_21_app_slash_welcome_dot_go, startloc_5_23_endloc_5_27_notify_slash_log_dot_go)).
% s.mailer.Ping() : a struct of another package, its own method
must(callgraph_golang_callee(startloc_11_2_endloc_11_17_app_slash_welcome_dot_go, startloc_9_20_endloc_9_24_notify_slash_notify_dot_go)).
% the callgraph edge, and to ( arg 0 ) into to ( param 1 , after self )
must(callgraph_golang_dispatch(startloc_9_21_endloc_9_28_app_slash_welcome_dot_go, startloc_5_24_endloc_5_28_notify_slash_smtp_dot_go)).
must(dataflow_arg_to_param(startloc_10_16_endloc_10_18_app_slash_welcome_dot_go, startloc_5_30_endloc_5_32_notify_slash_smtp_dot_go)).

% -----------------------------------------------------------------------------
% store/store.go
%
%   type Store interface {                               :3
%       Find( id int64 ) error                           :4
%       Ping() error                                     :5
%   }
%   func Of( c context.Context ) Store { .. }            :8
%
% store/db.go ( a type, its methods in two files )
%
%   type db struct{}                                     :3
%   func ( d db ) Ping() error { .. }                    :5
%
% store/find.go ( the kb has a class of its own per file : the receiver's )
%
%   func ( d db ) Find( id int64 ) error { .. }          :5
%
% app/show.go
%
%   func Show( c context.Context ) {                     :7
%       store.Of( c ).Find( 7 )                          :8
%   }

% interface Store
kb_class_def(startloc_3_6_endloc_3_11_store_slash_store_dot_go, 'Store', 'store/store.go').
kb_class_defined_in_dir(startloc_3_6_endloc_3_11_store_slash_store_dot_go, 'store').
kb_method_of_class(startloc_4_2_endloc_4_6_store_slash_store_dot_go, startloc_3_6_endloc_3_11_store_slash_store_dot_go).
kb_method_has_name(startloc_4_2_endloc_4_6_store_slash_store_dot_go, 'Find').
kb_callable_source_body_length(startloc_4_2_endloc_4_6_store_slash_store_dot_go, 0).
kb_method_of_class(startloc_5_2_endloc_5_6_store_slash_store_dot_go, startloc_3_6_endloc_3_11_store_slash_store_dot_go).
kb_method_has_name(startloc_5_2_endloc_5_6_store_slash_store_dot_go, 'Ping').
kb_callable_source_body_length(startloc_5_2_endloc_5_6_store_slash_store_dot_go, 0).

% struct db, db.go part
kb_class_def(startloc_3_6_endloc_3_8_store_slash_db_dot_go, db, 'store/db.go').
kb_class_defined_in_dir(startloc_3_6_endloc_3_8_store_slash_db_dot_go, 'store').
kb_method_of_class(startloc_5_15_endloc_5_19_store_slash_db_dot_go, startloc_3_6_endloc_3_8_store_slash_db_dot_go).
kb_method_has_name(startloc_5_15_endloc_5_19_store_slash_db_dot_go, 'Ping').
kb_param_i_of_callable(startloc_5_7_endloc_5_8_store_slash_db_dot_go, 0, startloc_5_15_endloc_5_19_store_slash_db_dot_go).
kb_param_has_name(startloc_5_7_endloc_5_8_store_slash_db_dot_go, self).
kb_callable_source_body_length(startloc_5_15_endloc_5_19_store_slash_db_dot_go, 1).

% struct db, find.go part
kb_class_def(startloc_5_9_endloc_5_11_store_slash_find_dot_go, db, 'store/find.go').
kb_class_defined_in_dir(startloc_5_9_endloc_5_11_store_slash_find_dot_go, 'store').
kb_method_of_class(startloc_5_15_endloc_5_19_store_slash_find_dot_go, startloc_5_9_endloc_5_11_store_slash_find_dot_go).
kb_method_has_name(startloc_5_15_endloc_5_19_store_slash_find_dot_go, 'Find').
kb_param_i_of_callable(startloc_5_7_endloc_5_8_store_slash_find_dot_go, 0, startloc_5_15_endloc_5_19_store_slash_find_dot_go).
kb_param_has_name(startloc_5_7_endloc_5_8_store_slash_find_dot_go, self).
kb_param_i_of_callable(startloc_5_20_endloc_5_22_store_slash_find_dot_go, 1, startloc_5_15_endloc_5_19_store_slash_find_dot_go).
kb_param_has_name(startloc_5_20_endloc_5_22_store_slash_find_dot_go, id).
kb_callable_source_body_length(startloc_5_15_endloc_5_19_store_slash_find_dot_go, 1).

% func Show( c context.Context )
kb_func_def(startloc_7_6_endloc_7_10_app_slash_show_dot_go, 'Show', 'app/show.go', 'app').
% store.Of( c ).Find( 7 )
kb_call_1st_party_func_defined_in_dir(startloc_8_2_endloc_8_14_app_slash_show_dot_go, 'Of', 'store').
kb_called_from(startloc_8_2_endloc_8_14_app_slash_show_dot_go, startloc_7_6_endloc_7_10_app_slash_show_dot_go).
kb_call_method_of_return_value(startloc_8_2_endloc_8_22_app_slash_show_dot_go, 'Find', startloc_8_2_endloc_8_14_app_slash_show_dot_go).
kb_called_from(startloc_8_2_endloc_8_22_app_slash_show_dot_go, startloc_7_6_endloc_7_10_app_slash_show_dot_go).

% db implements Store across its two files ( Ping in db.go, Find in find.go ),
% one answer per type ( its first part )
must(callgraph_golang_implements(startloc_3_6_endloc_3_8_store_slash_db_dot_go, startloc_3_6_endloc_3_11_store_slash_store_dot_go)).
must_not(callgraph_golang_implements(startloc_5_9_endloc_5_11_store_slash_find_dot_go, startloc_3_6_endloc_3_11_store_slash_store_dot_go)).
% a method on what a function of package store returns : the method of that
% name of the package's types, through the interface to its implementor
must(callgraph_golang_callee(startloc_8_2_endloc_8_22_app_slash_show_dot_go, startloc_5_15_endloc_5_19_store_slash_find_dot_go)).
must_not(callgraph_golang_callee(startloc_8_2_endloc_8_22_app_slash_show_dot_go, startloc_4_2_endloc_4_6_store_slash_store_dot_go)).
must(callgraph_golang_dispatch(startloc_7_6_endloc_7_10_app_slash_show_dot_go, startloc_5_15_endloc_5_19_store_slash_find_dot_go)).
