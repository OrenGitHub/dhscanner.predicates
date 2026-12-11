:- style_check(-singleton).

% -----------------------------------------------------------------------------
% TypeORM SQL sink catalog.
%
% Raw SQL text reaches the database through two TypeORM seams :
%
%   `manager.query( sql, params )`              -> the sql string as is
%     ( `EntityManager` / `DataSource` / `QueryRunner` ). Only arg 0 is
%     text, the params are bound : a constant sql is no sink.
%
%   `new Table( { name, columns: [ { name, type, default } ] } )`
%   `new TableColumn( { name, type, default } )`
%     -> schema builders : `queryRunner.createTable( new Table( .. ) )`
%     emits DDL with the names quoted but the `default` ( and the type )
%     spliced in verbatim, so a column definition built from input is SQL
%     injection. The constructor is the sink, not `createTable` : the
%     query runner usually comes out of a record of managers, whose type
%     the kb does not keep, while `Table` resolves through its import.

:- dynamic kb_call_resolved/2.
:- dynamic kb_arg_i_for_call/3.
:- dynamic kb_const_string/2.

sinks_sqli_nodejs_typeorm(Call) :- kb_call_resolved(Call, 'typeorm.Table').
sinks_sqli_nodejs_typeorm(Call) :- kb_call_resolved(Call, 'typeorm.TableColumn').
sinks_sqli_nodejs_typeorm(Call) :-
    sinks_typeorm_query_fqn(Fqn),
    kb_call_resolved(Call, Fqn),
    \+ sinks_typeorm_const_sql(Call).

sinks_typeorm_query_fqn('typeorm.EntityManager.query').
sinks_typeorm_query_fqn('typeorm.DataSource.query').
sinks_typeorm_query_fqn('typeorm.QueryRunner.query').

% `manager.query( 'SELECT .. WHERE id = $1', [ id ] )` : the sql is a
% constant, every value is bound
sinks_typeorm_const_sql(Call) :-
    kb_arg_i_for_call(Sql, 0, Call),
    kb_const_string(Sql, _).
