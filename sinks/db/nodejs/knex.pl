:- style_check(-singleton).

% -----------------------------------------------------------------------------
% knex raw SQL : `knex.raw( sql )` and the query builder's `whereRaw`,
% `orderByRaw`, .. ( `qb.whereRaw( .. )` on a builder param, or on any value )
% whose SQL text ( arg 0 ) is not a constant string : a template literal or a
% concatenation is how a value gets into the text. Bound parameters ( arg 1 )
% are not the text.
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_value/3.
:- dynamic kb_call_method_of_untyped_named_param/3.
:- dynamic kb_const_string/2.

sinks_sqli_nodejs_knex(Call) :-
    knex_raw_method(Method),
    knex_method_call(Call, Method),
    \+ knex_const_sql(Call).

sinks_sql_text_arg_nodejs_knex(Call, Sql) :-
    sinks_sqli_nodejs_knex(Call),
    kb_arg_i_for_call(Sql, 0, Call).

knex_method_call(Call, Method) :- kb_call_method_of_value(Call, Method, _).
knex_method_call(Call, Method) :- kb_call_method_of_untyped_named_param(Call, Method, _).

knex_const_sql(Call) :-
    kb_arg_i_for_call(Sql, 0, Call),
    kb_const_string(Sql, _).

knex_raw_method(raw).
knex_raw_method(whereRaw).
knex_raw_method(orWhereRaw).
knex_raw_method(andWhereRaw).
knex_raw_method(havingRaw).
knex_raw_method(orHavingRaw).
knex_raw_method(orderByRaw).
knex_raw_method(groupByRaw).
knex_raw_method(joinRaw).
