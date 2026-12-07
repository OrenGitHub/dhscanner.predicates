:- style_check(-singleton).
:- dynamic kb_call_method_of_return_value/3.

% -----------------------------------------------------------------------------
% sinks_db_read_golang_xorm( Call )
%
% A read of rows through xorm ( xorm.io/xorm ) : a finisher that fetches rows,
% called on the engine or a session, directly or after query builders :
%
%   s.engine.Get( &user )                                   Engine.Get
%   s.engine.ID( id ).Get( repo )                           Engine.ID -> Get
%   sess.Where( "name = ?", name ).And( .. ).Find( &rows )  Session.Where -> And -> Find
%
% The builders' args ( ID( id ), Where( .., name ) ) hold the key the rows are
% selected by : a user input key read with no check of the caller is a
% missing authorization.
% -----------------------------------------------------------------------------

sinks_db_read_golang_xorm(Call) :-
    kb_call_resolved(Call, Fqn),
    golang_xorm_receiver(Receiver),
    golang_xorm_read(Finisher),
    atomic_list_concat([ 'xorm.io/xorm', Receiver, Finisher ], '.', Fqn).
sinks_db_read_golang_xorm(Call) :-
    kb_call_method_of_return_value(Call, Finisher, Builder),
    golang_xorm_read(Finisher),
    golang_xorm_builder(Builder).

% a query builder call : on the engine or a session, or on another builder
golang_xorm_builder(Call) :-
    kb_call_resolved(Call, Fqn),
    golang_xorm_receiver(Receiver),
    golang_xorm_builder_method(Method),
    atomic_list_concat([ 'xorm.io/xorm', Receiver, Method ], '.', Fqn),
    !.
golang_xorm_builder(Call) :-
    kb_call_method_of_return_value(Call, Method, Inner),
    golang_xorm_builder_method(Method),
    golang_xorm_builder(Inner).

golang_xorm_receiver('Engine').
golang_xorm_receiver('Session').

golang_xorm_read('Get').
golang_xorm_read('Find').
golang_xorm_read('FindAndCount').
golang_xorm_read('Exist').
golang_xorm_read('Iterate').
golang_xorm_read('Rows').

golang_xorm_builder_method('ID').
golang_xorm_builder_method('Where').
golang_xorm_builder_method('And').
golang_xorm_builder_method('Or').
golang_xorm_builder_method('In').
golang_xorm_builder_method('NotIn').
golang_xorm_builder_method('Table').
golang_xorm_builder_method('Alias').
golang_xorm_builder_method('Join').
golang_xorm_builder_method('Cols').
golang_xorm_builder_method('AllCols').
golang_xorm_builder_method('Select').
golang_xorm_builder_method('Distinct').
golang_xorm_builder_method('OrderBy').
golang_xorm_builder_method('Asc').
golang_xorm_builder_method('Desc').
golang_xorm_builder_method('Limit').
golang_xorm_builder_method('GroupBy').
golang_xorm_builder_method('Having').
golang_xorm_builder_method('NoAutoCondition').
golang_xorm_builder_method('Unscoped').
