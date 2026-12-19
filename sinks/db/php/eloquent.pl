:- style_check(-singleton).

% -----------------------------------------------------------------------------
% Laravel Eloquent DB writes and reads.
%
% A query starts at a method of a 1st party model ( `Post::where( .. )` ) and
% goes on through the values each call returns ( `kb_call_method_of_return_value/3`,
% kbgen >= 2.9.0 ), typed by `utils_method_of_class_return_type/3` : the
% receiver of the next call, never an argument of it
% ( `utils_query_of_model_php_eloquent/2` ).
%
% Not covered : a Builder kept in a variable, `Post::find( $id )->update( .. )`,
% `$post->fill( .. )`, `$post->save()`, `DB::table( .. )`.
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_1st_party_imported_name/4.
:- dynamic kb_call_resolved/2.
:- dynamic kb_class_def/3.
:- dynamic kb_call_method_of_return_value/3.
:- dynamic kb_field_read_of_value/3.
:- dynamic kb_keyword_arg_for_call/3.
:- dynamic kb_arg_i_for_call/3.
:- dynamic kb_const_string/2.

% -----------------------------------------------------------------------------
% sinks_db_write_method_php_eloquent( Method, Values )
%
% `Method` writes the column values of its arg number `Values` ( an array,
% column => value ). The `firstOr*` / `updateOr*` methods find a row by the
% attributes of arg 0 and write the values of arg 1 ( `firstOrNew` writes them
% on the `save()` that follows it ).

sinks_db_write_method_php_eloquent('update', 0).
sinks_db_write_method_php_eloquent('create', 0).
sinks_db_write_method_php_eloquent('forceCreate', 0).
sinks_db_write_method_php_eloquent('insert', 0).
sinks_db_write_method_php_eloquent('firstOrNew', 1).
sinks_db_write_method_php_eloquent('firstOrCreate', 1).
sinks_db_write_method_php_eloquent('updateOrCreate', 1).

% -----------------------------------------------------------------------------
% sinks_db_write_php_eloquent_model( Write, Model )
%
% `Write` writes rows of the 1st party `Model`, from a query or from the model
% itself :
%
%   class Post extends Model { .. }
%   Post::where( 'id', $id )->update( [ 'title' => $title ] );
%   Post::create( [ 'title' => $title ] );
%   $class::withTrashed()->firstOrNew( [ 'id' => $id ], $values );   ( $class = Post::class )

sinks_db_write_php_eloquent_model(Write, Model) :-
    kb_call_method_of_return_value(Write, Method, Query),
    sinks_db_write_method_php_eloquent(Method, _),
    utils_query_of_model_php_eloquent(Query, Model).
sinks_db_write_php_eloquent_model(Write, Model) :-
    kb_call_method_of_1st_party_imported_name(Write, Method, Name, File),
    sinks_db_write_method_php_eloquent(Method, _),
    Method \== 'update',
    kb_class_def(Model, Name, File),
    utils_model_php_eloquent(Model, _).

sinks_db_write_php_eloquent(Write) :-
    sinks_db_write_php_eloquent_model(Write, _).

% -----------------------------------------------------------------------------
% sinks_db_write_php_eloquent_column( Write, Model, Column, Value )
%
% `Write` writes `Value` to the `Column` of `Model` : a constant key of the
% values array ( `[ 'title' => $title ]`, a keyword arg of the array in the
% kb ). Values that are not an array literal ( `$values` ) may hold any
% column : `Column` is then `'*'` and `Value` the whole array.

sinks_db_write_php_eloquent_column(Write, Model, Column, Value) :-
    sinks_db_write_php_eloquent_model(Write, Model),
    sinks_db_write_values_php_eloquent(Write, Array),
    kb_keyword_arg_for_call(Column, Value, Array).
sinks_db_write_php_eloquent_column(Write, Model, '*', Values) :-
    sinks_db_write_php_eloquent_model(Write, Model),
    sinks_db_write_values_php_eloquent(Write, Values),
    \+ kb_call_resolved(Values, '<dhscanner-instrumentation>[arrayify]').

sinks_db_write_values_php_eloquent(Write, Values) :-
    (   kb_call_method_of_return_value(Write, Method, _)
    ;   kb_call_method_of_1st_party_imported_name(Write, Method, _, _)
    ),
    sinks_db_write_method_php_eloquent(Method, I),
    kb_arg_i_for_call(Values, I, Write).

% -----------------------------------------------------------------------------
% sinks_db_read_php_eloquent_column( Read, Model, Column )
%
% `Read` returns the `Column` of rows of the 1st party `Model` : a model
% ( `first` ) or a collection of them ( `get` ). The columns are the
% constant args of the query's `select` calls, or `'*'` ( every column )
% when it has none :
%
%   Post::select( 'title' )->where( 'id', $id )->get()   --> Post, title
%   Post::where( 'id', $id )->first()                    --> Post, *

sinks_db_read_php_eloquent_column(Read, Model, Column) :-
    kb_call_method_of_return_value(Read, Method, Query),
    utils_method_of_class_return_type(Method, 'Illuminate.Database.Eloquent.Builder', Rows),
    Rows \== 'Illuminate.Database.Eloquent.Builder',
    utils_query_of_model_php_eloquent(Query, Model),
    sinks_db_read_column_php_eloquent(Query, Column).

% An attribute of a model instance is a read of that column : the instance
% holds its row ( `utils_value_of_class_php/2` ) :
%
%   function notify( Post $post ) { .. $post->title .. }   --> Post, title
sinks_db_read_php_eloquent_column(Read, Model, Column) :-
    kb_field_read_of_value(Read, Column, Receiver),
    utils_value_of_class_php(Receiver, Model),
    utils_model_php_eloquent(Model, _).

sinks_db_read_column_php_eloquent(Query, Column) :-
    utils_query_call_php_eloquent(Query, _, 'select'),
    !,
    utils_query_call_php_eloquent(Query, Select, 'select'),
    kb_arg_i_for_call(Arg, _, Select),
    kb_const_string(Arg, Column).
sinks_db_read_column_php_eloquent(_, '*').
