:- style_check(-singleton).

% -----------------------------------------------------------------------------
% Laravel Eloquent return types.
%
% utils_method_of_class_return_type( Method, Class, ReturnType )
%
% `Method` of the 3rd party `Class` returns a `ReturnType` :
%
%   class Post extends Model { .. }
%   Post::where( 'id', $id )                    --> Illuminate.Database.Eloquent.Builder
%   Post::where( 'id', $id )->select( 'title' ) --> Illuminate.Database.Eloquent.Builder
%   Post::where( 'id', $id )->get()             --> Illuminate.Database.Eloquent.Collection
%   Post::where( 'id', $id )->first()           --> Illuminate.Database.Eloquent.Model
%
% A model extends `Illuminate\Database\Eloquent\Model`, or
% `Illuminate\Foundation\Auth\User` ( which extends it ) for a user model.
% `where` and `select` build a query, they run nothing : the Builder runs it
% ( `get`, `first` read, `update` writes ). So do the soft delete scopes
% ( `withTrashed`, `onlyTrashed`, `withoutTrashed` ) and `query`.
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_1st_party_imported_name/4.
:- dynamic kb_call_method_of_return_value/3.
:- dynamic kb_call_resolved/2.
:- dynamic kb_call_method_of_class/3.
:- dynamic kb_class_def/3.
:- dynamic kb_class_has_1st_party_super/3.
:- dynamic kb_class_has_3rd_party_super/3.
:- dynamic kb_dataflow_edge/2.
:- dynamic kb_param_i_of_callable/3.
:- dynamic kb_arg_i_for_call/3.
:- dynamic kb_method_has_name/2.
:- dynamic kb_field_read_of_1st_party_imported_name/4.
:- dynamic kb_param_has_resolved_type/2.
:- dynamic kb_field_read_of_class/3.
:- dynamic kb_field_write_of_class/3.
:- dynamic kb_field_read_of_value/3.
:- dynamic kb_call_method_of_value/3.
:- dynamic kb_callable_returns_value/2.

utils_method_of_class_return_type('where', 'Illuminate.Database.Eloquent.Model', 'Illuminate.Database.Eloquent.Builder').
utils_method_of_class_return_type('where', 'Illuminate.Foundation.Auth.User', 'Illuminate.Database.Eloquent.Builder').
utils_method_of_class_return_type('select', 'Illuminate.Database.Eloquent.Model', 'Illuminate.Database.Eloquent.Builder').
utils_method_of_class_return_type('select', 'Illuminate.Foundation.Auth.User', 'Illuminate.Database.Eloquent.Builder').
utils_method_of_class_return_type('where', 'Illuminate.Database.Eloquent.Builder', 'Illuminate.Database.Eloquent.Builder').
utils_method_of_class_return_type('select', 'Illuminate.Database.Eloquent.Builder', 'Illuminate.Database.Eloquent.Builder').
utils_method_of_class_return_type('get', 'Illuminate.Database.Eloquent.Builder', 'Illuminate.Database.Eloquent.Collection').
utils_method_of_class_return_type('first', 'Illuminate.Database.Eloquent.Builder', 'Illuminate.Database.Eloquent.Model').
utils_method_of_class_return_type(Scope, Model, 'Illuminate.Database.Eloquent.Builder') :-
    member(Scope, ['query', 'withTrashed', 'onlyTrashed', 'withoutTrashed']),
    member(Model, ['Illuminate.Database.Eloquent.Model', 'Illuminate.Foundation.Auth.User']).
utils_method_of_class_return_type(Scope, 'Illuminate.Database.Eloquent.Builder', 'Illuminate.Database.Eloquent.Builder') :-
    member(Scope, ['withTrashed', 'onlyTrashed', 'withoutTrashed']).

% -----------------------------------------------------------------------------
% utils_model_php_eloquent( Model, Super )
%
% The 1st party `Model` extends the Eloquent `Super` ( `Model`, or `User`
% for a user model ), directly or through 1st party classes ( at most 8
% deep ) :
%
%   class BaseModel extends Model { .. }
%   class Post extends BaseModel { .. }         --> Post, Illuminate.Database.Eloquent.Model

utils_model_php_eloquent(Model, Super) :-
    utils_model_php_eloquent(Model, Super, 8).

utils_model_php_eloquent(Model, Super, _) :-
    kb_class_has_3rd_party_super(Model, _, Super),
    memberchk(Super, ['Illuminate.Database.Eloquent.Model', 'Illuminate.Foundation.Auth.User']).
utils_model_php_eloquent(Model, Super, Depth) :-
    Depth > 0,
    Next is Depth - 1,
    kb_class_has_1st_party_super(Model, Name, File),
    kb_class_def(Parent, Name, File),
    utils_model_php_eloquent(Parent, Super, Next).

% -----------------------------------------------------------------------------
% utils_query_of_model_php_eloquent( Query, Model )
%
% `Query` is a Builder over the rows of the 1st party `Model` : the value a
% model method returns, or a Builder method on such a value, any number of
% calls deep ( one `kb_call_method_of_return_value/3` per call ) :
%
%   Post::where( 'id', $id )                    --> Post
%   Post::select( 'title' )->where( 'id', $id ) --> Post
%
% The first call is on the model by name, or on a param holding a class name
% ( `utils_class_value_of_param_php/2` ) :
%
%   private function import( $class ) { $class::withTrashed() .. }
%   $this->import( Post::class );               --> Post

utils_query_of_model_php_eloquent(Query, Model) :-
    kb_call_method_of_1st_party_imported_name(Query, Method, Name, File),
    kb_class_def(Model, Name, File),
    utils_model_php_eloquent(Model, Super),
    utils_method_of_class_return_type(Method, Super, 'Illuminate.Database.Eloquent.Builder').
utils_query_of_model_php_eloquent(Query, Model) :-
    utils_method_of_class_return_type(Method, Super, 'Illuminate.Database.Eloquent.Builder'),
    Super \== 'Illuminate.Database.Eloquent.Builder',
    atom_concat('Unknown.', Method, Unknown),
    kb_call_resolved(Query, Unknown),
    utils_receiver_param_php(Query, Param),
    utils_class_value_of_param_php(Param, Model),
    utils_model_php_eloquent(Model, Super).
utils_query_of_model_php_eloquent(Query, Model) :-
    kb_call_method_of_return_value(Query, Method, Previous),
    utils_method_of_class_return_type(Method, 'Illuminate.Database.Eloquent.Builder', 'Illuminate.Database.Eloquent.Builder'),
    utils_query_of_model_php_eloquent(Previous, Model).

% -----------------------------------------------------------------------------
% utils_query_call_php_eloquent( Query, Call, Method )
%
% `Call` is one of the calls that build `Query` ( `Query` itself included ),
% a call of `Method`.

utils_query_call_php_eloquent(Query, Query, Method) :-
    kb_call_method_of_1st_party_imported_name(Query, Method, _, _).
utils_query_call_php_eloquent(Query, Query, Method) :-
    kb_call_method_of_return_value(Query, Method, _).
utils_query_call_php_eloquent(Query, Call, Method) :-
    kb_call_method_of_return_value(Query, _, Previous),
    utils_query_call_php_eloquent(Previous, Call, Method).

% -----------------------------------------------------------------------------
% utils_receiver_param_php( Call, Param )
%
% `Call` is a call on the param `Param` ( `$class::withTrashed()`,
% `$client->get( .. )` ) : the param flows into the call and is none of its
% args.

utils_receiver_param_php(Call, Param) :-
    kb_dataflow_edge(Param, Call),
    kb_param_i_of_callable(Param, _, _),
    \+ kb_arg_i_for_call(Param, _, Call).

% -----------------------------------------------------------------------------
% utils_class_value_of_param_php( Param, Class )
%
% A call site of the method that owns `Param` passes the name of the 1st
% party `Class` ( `Class::class` ) at the param's index. Every call site
% counts, so a param gets each class passed to it :
%
%   private function import( $class ) { .. }
%   $this->import( Post::class );              --> Post
%   $this->import( Comment::class );           --> Comment

utils_class_value_of_param_php(Param, Class) :-
    kb_param_i_of_callable(Param, I, Method),
    utils_call_site_of_method_php(Site, Method),
    kb_arg_i_for_call(Arg, I, Site),
    kb_field_read_of_1st_party_imported_name(Arg, 'class', Name, File),
    kb_class_def(Class, Name, File).

% `Site` calls the 1st party `Method` ( `callgraph_class_method_callee/2` ),
% looked up by the method's name first.
utils_call_site_of_method_php(Site, Method) :-
    kb_method_has_name(Method, Name),
    (   kb_call_method_of_class(Site, Name, _)
    ;   kb_call_resolved(Site, Name)
    ),
    callgraph_class_method_callee(Site, Method).

% -----------------------------------------------------------------------------
% utils_value_of_class_php( Value, Class )
%
% `Value` holds an instance of the 1st party `Class` : a param typed with it,
% an untyped param that a call site passes such a value, a field of `$this`
% or of such a value that some method writes such a value to
% ( `kb_field_write_of_class/3`, kbgen >= 2.14.0 ), a `new Class` or what a
% resolved call returns ( `callgraph_value_class/2` ), the event param of a
% Laravel listener, or an Eloquent relation read as a property, at most 4 of
% those hops :
%
%   class Renderer {
%       public function __construct( Post $post ) { $this->post = $post; }   --> $post
%       public function show() { $this->render( $this->post ); }           --> $this->post
%       private function render( $post ) { .. }                             --> $post
%   }
%   class NotifyFollowers {
%       public function handle( $event ) {                                  --> $event ( PostWasPublished )
%           $event->post->author->notify();                                 --> $event->post, ->author ( belongsTo )
%       }
%   }

utils_value_of_class_php(Value, Class) :-
    utils_value_of_class_php(Value, Class, 4).

utils_value_of_class_php(Param, Class, _) :-
    kb_param_has_resolved_type(Param, Type),
    Type \== 'Unknown',
    utils_class_type_php(Type, Class).
utils_value_of_class_php(Param, Class, Depth) :-
    Depth > 0,
    kb_param_has_resolved_type(Param, 'Unknown'),
    kb_param_i_of_callable(Param, I, Method),
    Next is Depth - 1,
    utils_call_site_of_method_php(Site, Method),
    kb_arg_i_for_call(Arg, I, Site),
    utils_value_of_class_php(Arg, Class, Next).
utils_value_of_class_php(Read, Class, Depth) :-
    Depth > 0,
    kb_field_read_of_class(Read, Field, Host),
    Next is Depth - 1,
    kb_field_write_of_class(Value, Field, Host),
    utils_value_of_class_php(Value, Class, Next).
utils_value_of_class_php(Read, Class, Depth) :-
    Depth > 0,
    kb_field_read_of_value(Read, Field, Receiver),
    Next is Depth - 1,
    utils_value_of_class_php(Receiver, Host, Next),
    utils_field_of_class_php(Host, Field, Class, Next).
utils_value_of_class_php(Value, Class, _) :-
    callgraph_value_class(Value, Class).
utils_value_of_class_php(Param, Event, _) :-
    kb_param_i_of_callable(Param, 0, Handle),
    kb_param_has_resolved_type(Param, 'Unknown'),
    callgraph_laravel_event_callee(Fire, Handle),
    callgraph_laravel_fired_event(Fire, Event).

% the field `Field` of a `Host` value holds a `Class` : one a method of
% `Host` writes, or an Eloquent relation `Field` of the model `Host`
utils_field_of_class_php(Host, Field, Class, Depth) :-
    kb_field_write_of_class(Value, Field, Host),
    utils_value_of_class_php(Value, Class, Depth).
utils_field_of_class_php(Model, Field, Related, _) :-
    utils_model_php_eloquent(Model, _),
    utils_relation_php_eloquent(Model, Field, Related).

% -----------------------------------------------------------------------------
% utils_relation_php_eloquent( Model, Name, Related )
%
% The method `Name` of the Eloquent `Model` returns a to-one relation of the
% 1st party `Related` ( so `$model->name` reads a `Related` ), possibly
% chained further :
%
%   public function author() { return $this->belongsTo( User::class )->withTrashed(); }
% -----------------------------------------------------------------------------

utils_relation_php_eloquent(Model, Name, Related) :-
    callgraph_java_lookup(Model, Name, Method),
    kb_callable_returns_value(Method, Returned),
    utils_relation_call_php_eloquent(Returned, Related, 4).

utils_relation_call_php_eloquent(Call, Related, _) :-
    kb_call_method_of_class(Call, Relation, _),
    memberchk(Relation, ['belongsTo', 'hasOne', 'morphOne', 'hasOneThrough']),
    kb_arg_i_for_call(Arg, 0, Call),
    callgraph_laravel_class_value(Arg, Related).
utils_relation_call_php_eloquent(Call, Related, Depth) :-
    Depth > 0,
    Next is Depth - 1,
    kb_call_method_of_return_value(Call, _, Inner),
    utils_relation_call_php_eloquent(Inner, Related, Next).

% `Type` is the type kbgen gives a value of the 1st party `Class`
% ( `kb_param_has_resolved_type/2` ) : built from the class, never split.
:- table utils_class_type_php/2.
utils_class_type_php(Type, Class) :-
    kb_class_def(Class, Name, File),
    atomic_list_concat(['<1st-party>[', File, '].', Name], Type).
