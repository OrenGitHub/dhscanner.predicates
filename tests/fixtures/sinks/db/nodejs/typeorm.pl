% fixture : sinks/db/nodejs/typeorm.pl
%
% src/modules/store/layout.ts
%
%   const runner = this.manager.connection.createQueryRunner();
%   await runner.createTable( new Table( { name: params.name, columns: this.cellsToColumns( params.cells ) } ) );

kb_call_resolved(startloc_22_20_endloc_22_63_src_slash_modules_slash_store_slash_layout_dot_ts, 'typeorm.EntityManager.connection.createQueryRunner').
kb_call_resolved(startloc_23_11_endloc_28_6_src_slash_modules_slash_store_slash_layout_dot_ts, 'typeorm.EntityManager.connection.createQueryRunner.createTable').
kb_call_resolved(startloc_24_7_endloc_27_9_src_slash_modules_slash_store_slash_layout_dot_ts, 'typeorm.Table').
% manager.query( sql, [ id ] ) / dataSource.query( sql ) / runner.query( sql )
kb_call_resolved(startloc_40_11_endloc_40_50_src_slash_modules_slash_store_slash_layout_dot_ts, 'typeorm.EntityManager.query').
kb_call_resolved(startloc_41_11_endloc_41_40_src_slash_modules_slash_store_slash_layout_dot_ts, 'typeorm.DataSource.query').
kb_call_resolved(startloc_42_11_endloc_42_40_src_slash_modules_slash_store_slash_layout_dot_ts, 'typeorm.QueryRunner.query').
% manager.query( 'SELECT * FROM layers WHERE id = $1', [ id ] ) : constant sql
kb_call_resolved(startloc_44_11_endloc_44_70_src_slash_modules_slash_store_slash_layout_dot_ts, 'typeorm.EntityManager.query').
kb_arg_i_for_call(startloc_44_25_endloc_44_60_src_slash_modules_slash_store_slash_layout_dot_ts, 0, startloc_44_11_endloc_44_70_src_slash_modules_slash_store_slash_layout_dot_ts).
kb_const_string(startloc_44_25_endloc_44_60_src_slash_modules_slash_store_slash_layout_dot_ts, 'SELECT * FROM layers WHERE id = $1').
% new TableColumn( { name, type, default } )
kb_call_resolved(startloc_43_11_endloc_43_60_src_slash_modules_slash_store_slash_layout_dot_ts, 'typeorm.TableColumn').

must(sinks_sqli_nodejs_typeorm(startloc_24_7_endloc_27_9_src_slash_modules_slash_store_slash_layout_dot_ts)).
must(sinks_sqli_nodejs_typeorm(startloc_40_11_endloc_40_50_src_slash_modules_slash_store_slash_layout_dot_ts)).
must(sinks_sqli_nodejs_typeorm(startloc_41_11_endloc_41_40_src_slash_modules_slash_store_slash_layout_dot_ts)).
must(sinks_sqli_nodejs_typeorm(startloc_42_11_endloc_42_40_src_slash_modules_slash_store_slash_layout_dot_ts)).
must(sinks_sqli_nodejs_typeorm(startloc_43_11_endloc_43_60_src_slash_modules_slash_store_slash_layout_dot_ts)).
% wired into the family api
must(sinks_sqli(startloc_24_7_endloc_27_9_src_slash_modules_slash_store_slash_layout_dot_ts)).

% a constant sql with bound values
must_not(sinks_sqli_nodejs_typeorm(startloc_44_11_endloc_44_70_src_slash_modules_slash_store_slash_layout_dot_ts)).
% the query runner itself, and createTable on it, are not the sink ( the Table is )
must_not(sinks_sqli_nodejs_typeorm(startloc_22_20_endloc_22_63_src_slash_modules_slash_store_slash_layout_dot_ts)).
must_not(sinks_sqli_nodejs_typeorm(startloc_23_11_endloc_28_6_src_slash_modules_slash_store_slash_layout_dot_ts)).
