% fixture : sinks/db/golang/xorm.pl

% -----------------------------------------------------------------------------
% store/users.go
%
%   func ( s store ) User( id int64 ) ( *User, error ) {
%       u := new( User )
%       return u, wrap( s.engine.ID( id ).Get( u ) )           :12
%   }
%   func ( s store ) Users( team string ) ( []*User, error ) {
%       var us []*User
%       return us, s.engine.Where( "team = ?", team ).Find( &us ) :17
%   }
%   func ( s store ) Count() ( int64, error ) {
%       return s.engine.Count( new( User ) )                  :21
%   }
%   func ( s store ) Del( id int64 ) error {
%       _, err := s.engine.ID( id ).Delete( new( User ) )     :25
%       return err
%   }
%   func ( s store ) Any() ( bool, error ) {
%       return s.engine.Exist( new( User ) )                  :30
%   }

% s.engine.ID( id ).Get( u ) : a finisher on a builder
kb_call_resolved(startloc_12_23_endloc_12_38_store_slash_users_dot_go, 'xorm.io/xorm.Engine.ID').
kb_call_resolved(startloc_12_23_endloc_12_45_store_slash_users_dot_go, 'xorm.io/xorm.Engine.ID.Get').
kb_call_method_of_return_value(startloc_12_23_endloc_12_45_store_slash_users_dot_go, 'Get', startloc_12_23_endloc_12_38_store_slash_users_dot_go).

% s.engine.Where( .. ).Find( &us ) : the same, on a builder of a builder's kind
kb_call_resolved(startloc_17_13_endloc_17_47_store_slash_users_dot_go, 'xorm.io/xorm.Engine.Where').
kb_call_resolved(startloc_17_13_endloc_17_57_store_slash_users_dot_go, 'xorm.io/xorm.Engine.Where.Find').
kb_call_method_of_return_value(startloc_17_13_endloc_17_57_store_slash_users_dot_go, 'Find', startloc_17_13_endloc_17_47_store_slash_users_dot_go).

% s.engine.Count( .. ) : counts, not a read of rows
kb_call_resolved(startloc_21_9_endloc_21_38_store_slash_users_dot_go, 'xorm.io/xorm.Engine.Count').

% s.engine.ID( id ).Delete( .. ) : a write
kb_call_resolved(startloc_25_12_endloc_25_27_store_slash_users_dot_go, 'xorm.io/xorm.Engine.ID').
kb_call_resolved(startloc_25_12_endloc_25_50_store_slash_users_dot_go, 'xorm.io/xorm.Engine.ID.Delete').
kb_call_method_of_return_value(startloc_25_12_endloc_25_50_store_slash_users_dot_go, 'Delete', startloc_25_12_endloc_25_27_store_slash_users_dot_go).

% s.engine.Exist( .. ) : a finisher, directly on the engine
kb_call_resolved(startloc_30_9_endloc_30_38_store_slash_users_dot_go, 'xorm.io/xorm.Engine.Exist').

must(sinks_db_read_golang_xorm(startloc_12_23_endloc_12_45_store_slash_users_dot_go)).
must(sinks_db_read_golang_xorm(startloc_17_13_endloc_17_57_store_slash_users_dot_go)).
must(sinks_db_read_golang_xorm(startloc_30_9_endloc_30_38_store_slash_users_dot_go)).
must(sinks_db_read(startloc_12_23_endloc_12_45_store_slash_users_dot_go)).
% the builder alone is not a read
must_not(sinks_db_read_golang_xorm(startloc_12_23_endloc_12_38_store_slash_users_dot_go)).
must_not(sinks_db_read_golang_xorm(startloc_21_9_endloc_21_38_store_slash_users_dot_go)).
must_not(sinks_db_read_golang_xorm(startloc_25_12_endloc_25_50_store_slash_users_dot_go)).
