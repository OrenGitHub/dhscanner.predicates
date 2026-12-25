# Changelog

Semver, see [CONTRIBUTING.md](CONTRIBUTING.md#versioning). Every release
records the kbgen version whose `kb_*` facts it targets ( `tests/kb_schema.pl` ).

## v11.1.0

Targets: dhscanner-kbgen 2.16.0 ( unchanged ).

- `endpoints/nodejs/ghost.pl`: Ghost api-framework controllers. An action is
  an object literal method named `query` whose first param is `frame`
  ( `browse: { query(frame) { .. } }` ) ; `frame` ( `frame.data`,
  `frame.options` ) is its user input. By the convention, like Koa : the
  route table wires actions by value through a pipeline, so verb `unknown`,
  url `{?}`. Needs the parsers' object literal method name as param 0.
- `callgraph/nodejs/module.pl`: calls into required modules.
  `callgraph_module_function/2` : `x.f()` on a whole required module calls
  its function `f` ( a function, or a top level variable holding a lambda ) .
  `callgraph_module_export/2` : a call through a module's exported value
  ( `themeService.api.getZip()` into `module.exports = { api: { getZip:
  storage.getZip } }` , followed into the other module ) . Both bind their
  args for the dataflow ( `dataflow_inter_callee/2` ) . Need parsers 1.1.85
  ( relative requires as 1st party imports, `[kv]` object properties,
  `[module_exports]` ) .
- Node sinks : `fs` / `fs/promises` / `fs-extra` reads, writes ( path arg, or
  the destination of a copy / move / rename ) and deletes
  ( `sinks_arbitrary_file_deletion_nodejs/1` , new ) ; SSRF through `got`,
  `axios`, `node-fetch`, `undici`, `request`, `superagent`,
  `@tryghost/request`, `http` / `https` ( url = arg 0, `sinks_ssrf_url_arg` ) ;
  express `res.redirect` on the handler's `res` param ; knex raw SQL
  ( `raw`, `whereRaw`, `orderByRaw`, .. ) whose text is not a constant
  string ( `sinks/db/nodejs/knex.pl` , new ; text = arg 0 ,
  `sinks_dangerous_arg` ) .

## v11.0.0

Targets: dhscanner-kbgen 2.16.0 ( `kb_var_has_resolved_type/2` ).

- `callgraph/java/overload.pl`: an arg's static type also comes from a local's
  declared type ( `kb_var_has_resolved_type/2` ) : `String in = body.get( "in" ).asText();
  toJsonNode( in )` binds `toJsonNode( String )`, no longer `toJsonNode( Path )`.
  Needs codegen's declared local types ( a declared type that names an import
  wins over the initializer's ).

## v10.2.0

Targets: dhscanner-kbgen 2.15.0 ( unchanged ).

- `callgraph/java/overload.pl`: `callgraph_call_fits/2`, java overloads told
  apart by the args' static types. A call binds a method of its name unless
  some arg's type is known ( `kb_param_has_resolved_type/2` of the arg, a
  param of the caller ) , the type of the param at that index is known, and
  one of the two is a final `java.lang` scalar the other cannot pass as
  ( `String` into a `Path`, a number into a `Device` ) . An unknown type on
  either side fits. `JacksonUtil.toJsonNode( requestBody )` with a `String`
  binds `toJsonNode( String )`, no longer `toJsonNode( Path )` and its
  `Files.readAllBytes`. Applied to java dispatch, class method calls and the
  arg to param dataflow step. Needs the parsers' `java.lang` fqns ( parsers
  1.1.84 ) to fire.
- `sinks/files/java/native.pl`: `ImageIO.read` is a file read only when its
  arg 0 is not a stream ( `new ByteArrayInputStream( data )`, a param typed
  `InputStream` ) : a stream one decodes bytes already read.

## v10.1.0

Targets: dhscanner-kbgen 2.15.0 ( unchanged ).

- `sinks/db/java/jpa.pl`: `sinks_sql_text_arg_java/2`, the arg of a SQL sink
  that holds the query text ( arg 0 ). The criteria api overload
  `createQuery( criteriaQuery )` ( a param typed with a `jakarta` / `javax`
  `persistence.criteria` query type ) takes no text and is no sink : its
  values are bound parameters, even when the query object was built from a
  request scoped context.
- `sinks/api.pl`: `sinks_dangerous_arg/2`, the arg a value must reach to make
  a sink dangerous : the url of an SSRF / open redirect sink
  ( `sinks_url_arg/2` ) or the text of a SQL sink. Hosts reach such a sink
  only through it ( the session or `EntityManager` it is called on does not
  change what the query says ). `tests/host.pl`: the host also calls
  `sinks_dangerous_arg/2`.

## v10.0.0

Targets: dhscanner-kbgen 2.15.0 ( `kb_field_read_of_1st_party_dir_type/4` ).

- `endpoints/golang/router.pl`: routes registered on any value
  ( `kb_call_method_of_value`, e.g. `r := hs.RouteRegister` ), a handler
  that is a method value ( `hs.Logout` : the method of that name whose `self`
  receiver has the value's resolved type ; or `hs.Files.Handler`, a value
  typed with another 1st party package's type : the method of that type in
  that directory ), wrapped or not in a one arg adapter call
  ( `routing.Wrap( hs.Star )` ). A method's user input is its param after
  the receiver. `Any` routes every verb ( verb `unknown` ).
- `sinks/ssrf/golang/native.pl`: `http.NewRequest` ( url arg 1 ) and
  `http.NewRequestWithContext` ( url arg 2 ) are SSRF sinks too, the request
  a handler builds is sent ; `sinks_ssrf_url_arg_golang/2`.
- `sinks/open_redirects/golang/native.pl`: `http.Redirect` ( url arg 2 ).
- `sinks/open_redirects/golang/grafana.pl`: the `Redirect` method of the
  request context types, and the `response.Redirect` helper ( url arg 0 ).
- `sinks/api.pl`: `sinks_url_arg/2`, the url arg of an SSRF or an open
  redirect sink. `tests/host.pl`: the host also calls `sinks_url_arg/2`.

## v9.2.0

Targets: dhscanner-kbgen 2.14.0 ( unchanged ).

- `dataflow/scalar.pl`: `dataflow_scalar_input/1`, a param declared with a
  scalar type ( an id, a number, a flag, a date ; c# `System.Guid`,
  `System.Int32`, .. as the parsers resolve them ). An endpoint that binds
  its params by declared type rejects a value that does not parse, so such
  a user input cannot carry text into a sink. Hosts let it reach a DBRead
  sink only ( it still chooses the record read : IDOR ).
- `tests/host.pl`: the host also calls `dataflow_scalar_input/1`.

## v9.1.0

Targets: dhscanner-kbgen 2.14.0 ( unchanged ).

- `sinks/ssrf/php/native.pl`: `sinks_ssrf_url_arg_php/2`, the arg of an
  outgoing request that holds its url ( arg 0 ; arg 1 of Guzzle `request` /
  `requestAsync` and of the `Http` facade's `send` ). `sinks/api.pl`:
  `sinks_ssrf_url_arg/2`. Hosts reach an SSRF sink with a url arg only
  through it : a value in the body, the form params or a builder's body
  does not choose where the request goes.
- `dataflow/api.pl`: the kb's edge from a value into `this` ( a field write
  makes the whole object hold the value ) is left out ; the value reaches
  the reads of that very field ( `dataflow/fields.pl` ). One tainted field
  no longer taints every call on the object.
- `tests/host.pl`: the host also calls `callgraph_callables_within/3`,
  `callgraph_reach_bfs_parents/5`, `callgraph_reach_chain_to/5`,
  `dataflow_reach/3` and `sinks_ssrf_url_arg/2` ( queryengine's stored
  input readers query ).

## v9.0.0

Targets: dhscanner-kbgen 2.14.0 ( `kb_field_read_of_value/3`,
`kb_field_write_of_class/3`, `kb_call_method_of_value/3`, new ).

- `utils/types/php/eloquent.pl`: `utils_value_of_class_php/2`, a value that
  holds an instance of a 1st party class : a param typed with it, an untyped
  param a call site passes one ( `utils_call_site_of_method_php/2` ), a field
  of `$this` or of such a value that a method writes one to, a `new C` or
  what a resolved call returns ( `callgraph_value_class/2` ), the event param
  of a Laravel listener, or an Eloquent to-one relation read as a property
  ( `utils_relation_php_eloquent/3` : `belongsTo` / `hasOne` / `morphOne` /
  `hasOneThrough`, possibly chained ), at most 4 hops.
  `utils_model_php_eloquent/2` only takes the Eloquent supers ( `Model`,
  `User` ).
- `sinks/db/php/eloquent.pl`: an attribute of a model instance is a read of
  that column ( `function notify( Post $post ) { .. $post->title .. }` ).
- `callgraph/return_value.pl` ( new ): a method called on what a call returns
  ( `new C`, `return new C`, `return $this`, any depth of fluent calls ).
- `callgraph/php/laravel.pl` ( new ): a job's `dispatch` family runs its
  `handle` and constructor ; `event( new E )` / `E::dispatch` runs the
  `handle` of every listener the event service provider's `$listen` maps
  `E` to ( `<dhscanner-instrumentation>[array-item]` pairs, parsers ).
- `callgraph/php/value.pl` ( new ): a method called on a value of a 1st party
  class ( `utils_value_of_class_php/2` ).
- `dataflow/php/native.pl` ( new ): data that moves into an arg or the
  receiver : `file_put_contents( P, C )` ( C -> P ), `ZipArchive::open( P )`
  ( P -> the archive ), `ZipArchive::extractTo( D )` ( the archive -> D ).
- `dataflow/fields.pl` ( new ): a value written to a field of `this` flows to
  the reads of that field in the class's methods.
- `dataflow/php/laravel.pl` ( new ): a job's `dispatch` args flow to its
  constructor's params, in order.
- `sinks/ssrf/php/native.pl` ( new ): `sinks_ssrf_php/1`, outgoing http
  requests from PHP. Guzzle ( `GuzzleHttp\Client` built in place or typed ):
  the verbs, their `Async` forms, `request` / `send` / `sendRequest`, and a
  method whose name is not a constant ( `$client->{ $verb }( url )`, the
  method `<dhscanner-instrumentation>[dynamic-method]` of parsers >= 1.1.81 ).
  The Laravel `Http` facade : a verb on the facade, or on a chain of its
  pending request builders ( `Http::withHeaders( .. )->timeout( 5 )->post( url )` ).
- `sinks/api.pl`: `sinks_ssrf/1` includes PHP.
- `utils/types/php/eloquent.pl`: a model extends `Model` / `User` through
  1st party classes too ( `class Post extends BaseModel`,
  `utils_model_php_eloquent/2` ). The soft delete scopes ( `withTrashed`,
  `onlyTrashed`, `withoutTrashed` ) and `query` return a Builder. A query
  may start on a param that holds a class name
  ( `function import( $class ) { $class::withTrashed() .. }` ) : its models
  are the `X::class` args every call site passes at that index
  ( `utils_class_value_of_param_php/2`, `utils_receiver_param_php/2` ).
- `sinks/db/php/eloquent.pl`: more writes : `create` / `forceCreate` /
  `insert` ( values in arg 0 ), `firstOrNew` / `firstOrCreate` /
  `updateOrCreate` ( values in arg 1 ), on a query or on the model itself.
  Values that are not an array literal may hold any column : the write's
  column is `'*'` and its value the whole array. Hosts match a `'*'` write
  with a read of any column ( queryengine `templateDBReads.pl` ).


## v8.0.0

Targets: dhscanner-kbgen 2.13.0 ( `kb_field_read_of_class/3`, new ).

- `endpoints/nodejs/nestjs.pl` ( new ): NestJS endpoints. A method decorated
  with `@Get` / `@Post` / `@Put` / `@Delete` / `@Patch` / `@Options` /
  `@Head` / `@All` ( `@nestjs/common` ), the url joined from the
  `@Controller` prefix ( a string, or the `path` of an object ) and the
  method path. User input = handler params decorated with `@Body` /
  `@Query` / `@Param` / `@Headers` / `@Req` / `@Request` /
  `@UploadedFile(s)`.
- `sinks/db/nodejs/typeorm.pl` ( new ): TypeORM SQL sinks, the schema
  builders `new Table( .. )` / `new TableColumn( .. )` ( column defaults are
  spliced into the DDL verbatim ) and `EntityManager` / `DataSource` /
  `QueryRunner` `.query( sql, .. )` unless the sql is a constant.
- `callgraph/nodejs/dispatch.pl` ( new ), `dataflow/nodejs/dispatch.pl`
  ( new ): a dispatch table of methods called through
  `Function.prototype.call` ( `this.handlerOf( key ).call( this, params )`
  over `{ a: this.a, b: this.b }[ key ]` ) calls every method of the table ;
  arg I + 1 of `.call` flows into param I. Not narrowed by the key.

## v7.1.0

Targets: dhscanner-kbgen 2.12.0 ( unchanged ).

- `sinks/db/golang/xorm.pl` ( new ): xorm reads of rows, `Get` / `Find` /
  `FindAndCount` / `Exist` / `Iterate` / `Rows` on the engine or a session,
  directly or after query builders ( `ID` / `Where` / `And` / .. ).
- `sinks/api.pl`: `sinks_db_read/1` ( new host call ), a database read. Its
  key from user input is a missing authorization candidate ( queryengine's
  `DBRead` sink kind, dhscanner-kbapi >= 3.2.0 ).
- `callgraph/golang/dispatch.pl`: a method called on what a function of a
  1st party package returns ( `store.Of( c ).Find( id )` ) goes to the types
  of that package with that method name ; a type whose methods sit in several
  files of its package ( one kb class per file ) is one type, for its methods
  and for `implements`. `implements` looks methods up by name first and is
  tabled ( once per interface ).

## v7.0.2

Targets: dhscanner-kbgen 2.12.0 ( unchanged ).

- `sinks/files/golang/native.pl`, `sinks/files/python/native.pl`: the file
  write sinks bind the arg first. With the arg bound ( reachable sinks
  classify each reached call's args ) they walked every resolved call of the
  kb per arg : ~60 s per reachable sinks query on a large kb, ~2 s now.

## v7.0.1

Targets: dhscanner-kbgen 2.12.0 ( unchanged ).

- `callgraph/golang/dispatch.pl`: `callgraph_golang_dispatch/2` binds the
  caller's call sites first, like the java and class method edges. It resolved
  every method call of the kb before filtering by the caller, so each callgraph
  expansion walked the whole kb, on any language : the 10 hop reach from a
  handler ( rails `params` of called helpers ) went from ~0.2 s to ~1 s per
  handler on a large java kb, past the queryengine timeout on a large rails one.

Targets: dhscanner-kbgen 2.12.0 ( new facts
`kb_call_method_of_1st_party_dir_name/4`, `kb_class_defined_in_dir/2` ).
Full effect needs parsers >= 1.1.77 ( go interfaces as classes, struct field
types ) and codegen >= 1.0.54 ( go methods hosted by their declared class,
field reads typed by data members ).

- `callgraph/golang/dispatch.pl` ( new ): a go method call on a 1st party
  type goes to the struct's method, or, on an interface, to the method of each
  implementor : a type with a method of each of the interface's names ( go has
  no `implements` ). An interface is a class whose methods have no body and no
  params. Wired into the callgraph and `dataflow_inter_callee/2`.
- `sinks/files/golang/native.pl`: file reads ( `os.Open`, `os.OpenFile`,
  `os.ReadFile` ) and writes ( the path of `os.WriteFile`, `os.Create` ).
- `dataflow/api.pl`: `dataflow_inter_path/3` crosses any number of calls : a
  breadth first walk over intra edges and call crossings, each node once, the
  shortest path. It replaces the 1 or 2 calls search
  ( `dataflow_inter_path_1_hop/3`, `dataflow_inter_path_2_hops/3` are gone ).
  Measured on every endpoint of two large kbs : at most ~7.7k nodes reached
  per source, 0.39 s at worst.

## v6.0.0

Targets: dhscanner-kbgen 2.11.0 ( new fact
`kb_field_read_of_1st_party_dir_name/3` ). Full effect needs parsers
>= 1.1.76 ( go receivers named `self`, go generics ) and codegen >= 1.0.52.

- `endpoints/golang/router.pl` ( new ): chi / gin style go routers. A route
  is a verb method called on a router ( `r.Get( path, .., handler )` ), the
  path first, the handler last : a function of a 1st party package passed by
  name, or a lambda. The url joins the paths of the enclosing
  `Group( path, func() { .. } )` calls. The handler's param 0 is user input
  ( `endpoints_user_input_golang/1` ).
- `dataflow/api.pl`: arg *i* of a call to a method whose param 0 is `self`
  binds param *i + 1* ( `dataflow_param_index/3` ) : a python method, and a
  go method, whose receiver the parser names `self`. A `@staticmethod` or a
  plain function maps as is.
- `dataflow/api.pl`: a value a lambda returns flows to the lambda value
  ( `dataflow_edge_lambda_return/2` ), so a call through a variable holding
  the lambda gets it.

## v5.3.0

Targets: dhscanner-kbgen 2.10.0 ( no new facts ). Full effect needs parsers
>= 1.1.74 ( relative typescript imports ) and codegen >= 1.0.51 ( ternary
typed by its branches ).

- `endpoints/nodejs/koa.pl` ( new ): a koa handler is a callable whose
  `ctx` param is a controller action ( a method of a dict literal, param 1
  after the method name, or a `key: ( ctx ) => ...` pair ). Its `ctx` is user
  input ( `endpoints_user_input_koa/1` ), and the handler is an
  `endpoints_http/4` with an unknown verb and url ( `'{?}'` ).
- `dataflow/api.pl`: `dataflow_inter_callee/2` resolves a method called on
  what a 1st party call returns ( a service locator,
  `lookup( 'order' ).place( item )` ) to the one 1st party function of that
  name, and only when there is exactly one ( no method shares the name ).

## v5.2.0

Targets: dhscanner-kbgen 2.10.0 ( no new facts ).

- `dataflow/api.pl`: `dataflow_inter_callee/2` resolves a call on a typed
  1st party receiver by virtual dispatch, as the callgraph already does
  ( `callgraph_java_receiver_class/3`, `callgraph_java_dispatch_class/2`,
  `callgraph_java_lookup/3` ) : an arg passed to a method called through an
  interface ( or base class ) field flows to the param of each 1st party
  implementor's method. Before, the dataflow stopped at the interface call
  while the callgraph reached the implementor.

## v5.1.0

Targets: dhscanner-kbgen 2.10.0 ( no new facts ). Needs parsers >= 1.1.72
for the python `1st-party-import-from-dunder-init` and `iterate-over` tags.

- `endpoints/python/django.pl`: a route url may be an f-string
  ( runner #256 ) : its const string parts, joined in arg order, with no
  leading `^`, no trailing `$` and no `//` ( `fr'^items/{ID}/edit$'` ->
  `items/edit` ). A class view may be a name imported from a 1st party
  file ( `from .views import ItemView` then `ItemView.as_view()` ),
  defined there or re-exported by a package `__init__.py`
  ( new `python_imported_class/3`, up to 8 re-export levels ).
- `dataflow/api.pl`: `dataflow_inter_path/3` crosses one call, else two
  ( new `dataflow_inter_path_1_hop/3`, `dataflow_inter_path_2_hops/3` ).
  Both walk forward from the bound source ( breadth first
  `dataflow_reach/3`, `dataflow_inter_step/2` : arg -> param, or a
  returned value -> the calls of its method ) instead of enumerating every
  inter edge of the kb first, which ran past the queryengine timeout on a
  large kb whenever no 1 hop path existed. Same name / arity : the host
  call is unchanged.

## v5.0.0

Targets: dhscanner-kbgen 2.10.0 ( new fact `kb_called_from_script/2` : a
call made at the top level of a script, with the script's file name ), so a
major. Needs parsers >= 1.1.71 for the php globals tags
( `native-php-globals-read` / `native-php-globals-write` ).

- `callgraph/reach.pl`: a call whose arg 0 is a constant file name ( a
  Laravel view, after fronts rewrote it to its `.blade.php` path ) reaches
  the script of that file. New `callgraph_reaches_call_bounded_chain/4` :
  like `callgraph_reaches_call_bounded/3`, plus the call sites from the
  source down to the reached call ( BFS, first parent per callee ).
- `dataflow/php/blade.pl` ( new ): a value passed to a view as a keyword
  arg flows to the view's unbound var of that name, 1 or 2 hops ( the view
  itself, or a view it includes ). No transitive closure.
- `dataflow/php/globals.pl` ( new ): a write to `$GLOBALS[ k ]` flows to a
  read of `$GLOBALS[ k ]` inside a callee of a call from the writer's
  caller.
- `dataflow/api.pl`: `dataflow_bounded_intra_path/5` walks kb edges plus
  the blade and globals edges.
- `sinks/api.pl`: new family entry point `sinks_db_read_column/3`, wired to
  the eloquent reads. New host calls : `callgraph_reaches_call_bounded_chain/4`,
  `sinks_db_read_column/3`.

## v4.1.0

Targets: dhscanner-kbgen 2.9.0 ( no new facts ).

- `sinks/api.pl`: new family entry point `sinks_db_write_column/4`
  ( `Call` writes `Value` to `Column` of the 1st party `Model` ), wired to
  `sinks_db_write_php_eloquent_column/4`. New host calls :
  `sinks_db_write/1`, `sinks_db_write_column/4` ( queryengine's dataflow
  path reports the model + column a path stores into, kbapi 2.0.0 ).

## v4.0.0

Targets: dhscanner-kbgen 2.9.0 ( no new facts ). Needs parsers >= 1.1.69 :
php array literals are now `<dhscanner-instrumentation>[arrayify]` ( was the
bare `arrayify` ), so a major.

- `endpoints/php/laravel.pl`: the handler pair `[ X::class, 'm' ]` is matched
  as `'<dhscanner-instrumentation>[arrayify]'`.
- `sinks/files/php/native.pl` ( new ): `include` / `require` ( and `_once` )
  of a non constant file, `<dhscanner-instrumentation>[dynamic-import]( file )`
  in the kb ( parsers >= 1.1.69 ), is a read sink ( local file inclusion ),
  `sinks_arbitrary_file_read_php/1`, wired into `sinks_arbitrary_file_read/1`.
  A constant file ( `include 'a.php'` ) is not a call.

## v3.0.0

Targets: dhscanner-kbgen 2.9.0 ( new facts
`kb_field_read_of_1st_party_imported_name/4`, `kb_return_value_of_call/2`,
`kb_call_method_of_return_value/3`, so a major ). Laravel routes, Eloquent
writes.

- `endpoints/php/laravel.pl`: `Route::get / post / put / delete / patch /
  options / any( uri, action )` on the `Route` facade ; the action is
  `[ X::class, 'm' ]` ( method `m` of the 1st party class `X` ), `X::class`
  ( `__invoke` ) or a closure ; the uri gets Laravel's leading `/`. Every
  handler param is user input ( `endpoints_user_input_kind_laravel/2` ) :
  a `{..}` url segment's one is a `PathVariable`, the others the
  `RequestObject`. Not covered : route groups ( their middleware and
  prefix ; the kb does not link a call to the call it is chained on ),
  `Route::resource`, `Route::match`, `'Controller@method'`.
  New host calls : `endpoints_http_laravel/4`, `endpoints_user_input_kind_laravel/2`.
- `utils/` ( new family ): domain knowledge of 3rd party code the kb cannot
  say. `utils/types/php/eloquent.pl`: `utils_method_of_class_return_type/3`,
  `where` of an Eloquent model ( `Illuminate.Database.Eloquent.Model`,
  `Illuminate.Foundation.Auth.User` ) returns a Builder.
- `sinks/db/php/eloquent.pl`: `Model::where( .. )->update( .. )` writes rows
  of the 1st party model ( `sinks_db_write_php_eloquent_model/2` ) ; new
  family entry point `sinks_db_write/1`. `update` has to be called on the
  value the query returns ( `kb_call_method_of_return_value/3` ), not on an
  argument. `sinks_db_write_php_eloquent_column/4` : the written column, a
  constant key of the update array ( a keyword arg of the array, parsers
  php `'k' => v` ). `sinks_db_read_php_eloquent_column/3` : a `get` /
  `first` read of the model's rows, the columns its `select` calls name
  ( `'*'` without one ). A query goes any number of calls deep
  ( `utils_query_of_model_php_eloquent/2` : `where` / `select` on a
  Builder ). Not covered : a Builder in a variable, `find( .. )->update( .. )`,
  `save()`, `DB::table( .. )`.
- `tests/kb_schema.pl`: kbgen 2.9.0, `kb_field_read_of_1st_party_imported_name/4`,
  `kb_return_value_of_call/2`, `kb_call_method_of_return_value/3`.

## v2.1.0

Targets: dhscanner-kbgen 2.5.0. C# ( ASP.NET Core ) catalogs, no new kb
fact. The kb does not resolve C# `using` namespaces nor type C# receivers,
so attributes match by their short name ( `'HttpPost'` ) and sinks by the
exact spelling the kb gives the call ( `'Unknown.Database.ExecuteSqlRawAsync'`,
the `'HttpRequestMessage'` constructor ) ; whole atoms only.

- `endpoints/csharp/aspnet.pl`: attribute routed actions ( `[HttpGet]` ..
  `[HttpPatch]`, `[AcceptVerbs]`, `[Route]` alone = `unknown` ), the class
  `[Route]` prefix joined with the action template ( `/` and `~/` are
  absolute ) ; every action param is user input except `[FromServices]` /
  `[FromKeyedServices]`, its kbapi kind from the binding source attribute
  ( `endpoints_user_input_kind_aspnet/2`, none = `RequestParam` ) ;
  `[Authorize]` on the action or its class, unless `[AllowAnonymous]`.
  New host calls : `endpoints_http_aspnet/4`, `endpoints_user_input_kind_aspnet/2`
  ( queryengine's `SelectHttpHandlers` reads the kinds ).
- `sinks/open_redirects/csharp/aspnet.pl`: `Redirect` & co with no receiver
  ( `ControllerBase`, unless the class defines its own ), `Response.Redirect`,
  `Results.Redirect`, `new RedirectResult( url )`.
- `sinks/ssrf/csharp/native.pl`: `new HttpRequestMessage( .. )`, `HttpClient`
  methods on `IHttpClientFactory.CreateClient()` or `new HttpClient()`,
  `WebClient`, RestSharp `new RestClient( url )`.
- `sinks/db/csharp/efcore.pl`: EF Core `ExecuteSqlRaw( Async )`,
  `SqlQueryRaw`, `FromSqlRaw` ; ADO.NET command constructors.
- `sinks/files/csharp/native.pl`: `FileStream`, `StreamReader` / `StreamWriter`,
  the `File.ReadAll* / WriteAll* / AppendAll*` methods, `FileInfo.Delete`,
  `PhysicalFile`.

- `dataflow/api.pl`: `dataflow_inter_path/3` also takes the source passed
  on as is ( `RedirectToReturnUrl( returnUrl )` ). The kb locates such an
  arg at the variable's own definition, so the caller side path is empty,
  and the one hop clause wanted at least one edge : any language, a param
  handed straight to a 1st party method had no path. New helper
  `dataflow_inter_callee/2`, not a host call.

Not covered yet ( each needs a kb fact first ) : `Request.Query[ .. ]` &
co ( no C# field read resolution ), a `[Route]` / `[Authorize]` inherited
from a base controller or a custom `AuthorizeAttribute` ( no C# super
facts ), static class receivers ( `File.Delete( p )` reads `'Unknown.Delete'` ).

## v2.0.1

Targets: dhscanner-kbgen 2.5.0. Fix : `callgraph/java/dispatch.pl`,
`auth/nodejs/native.pl`, `sinks/db/ruby/mini_sql.pl` declare
`:- dynamic kb_call_method_of_1st_party_imported_name/4`. A kb with no
1st party imported name call ( eg a one-file scan ) raised an existence
error on the first callgraph hop, so the whole reachable-sinks query
failed ( queryengine reported 0 sinks ).

## v2.0.0

Targets: dhscanner-kbgen 2.5.0. **Major** : needs the newer kbgen. kbgen no
longer writes Haskell `show` into kb atoms : a 1st party callee is spelled
`'<1st-party>[File].Name.m'` ( was
`'FirstPartyImport (FirstPartyImportContent {...}).m'` ), and `Name.m( .. )`
on a name imported from a 1st party file is the new fact
`kb_call_method_of_1st_party_imported_name( Call, Method, Name, File )`.

- `callgraph/java/dispatch.pl`, `auth/nodejs/native.pl`,
  `sinks/db/ruby/mini_sql.pl` join on the new fact instead of splitting the
  Show atom on `"` ( `callgraph_java_first_party_method/4`,
  `ruby_toplevel_name_method/4` are gone ; `callgraph_java_receiver_class`
  is now `/3`, keyed by the call ). Same edges and sinks as v1.9.0 on the
  fixtures. Not in `host_calls/1`.
- `tests/kb_schema.pl`: kbgen 2.5.0, `kb_call_method_of_1st_party_imported_name/4`.

## v1.9.0

Targets: dhscanner-kbgen 2.4.0. A new sink fqn, no new kb fact.

- `sinks/files/java/native.pl`: `javax.imageio.ImageIO.read` is a file read
  ( java SE, `java.desktop` ). The kb fqn carries no overload, so
  `read( File | URL | InputStream | ImageInputStream )` all match ; the File
  one opens the path, eg `ImageIO.read( new File( base + "/" + name ) )`.
  Fixture : the read, and `ImageIO.write` is not one.

## v1.8.0

Targets: dhscanner-kbgen 2.4.0. A new sink catalog, no new kb fact.

- `sinks/open_redirects/java/spring.pl`: `sinks_open_redirect_java_spring/1`,
  spring's `Location` header redirects, wired into `sinks_open_redirect/1`.
  kbgen names a chained builder call by the whole chain, so the sink is the
  exact Fqn of the `.location( .. )` link :
  `org.springframework.http.ResponseEntity.status.location`, plus
  `org.springframework.http.HttpHeaders.setLocation`. ThingsBoard
  `AuthController#checkActivateToken` / `#checkResetToken` : the
  `@RequestParam` token -> `"/login/..?token=" + ..` -> inherited
  `BaseController#redirectTo` -> `URI.create` -> `.location( uri )` :1699
  ( OrenGitHub/dhscanner.runner#161 ).

## v1.7.0

Targets: dhscanner-kbgen 2.4.0. A new dataflow shape, no new kb fact.

- `dataflow/api.pl`: `dataflow_inter_edge_from_return_to_call/2`, a value a
  method of a 1st party class returns ( `kb_callable_returns_value/2` ) flows
  to every call of it that `callgraph_class_method_callee/2` resolves. Context
  insensitive : one tainted return is enough. Chatwoot
  `SlackUploadsController#show` : `params[:sender_type]` ( `avatar_url` :30 )
  -> the returned string -> `avatar_url` :9 -> `redirect_to` :9
  ( OrenGitHub/dhscanner.runner#158 ).

## v1.6.1

Targets: dhscanner-kbgen 2.4.0. Needs parsers 1.1.57 for java `this.m( .. )`
edges ( lowered to the bare call `m( .. )`, like ruby's receiverless call ).

- `callgraph/java/dispatch.pl`: `'Unknown.<method>'` is no edge. It was read
  as a call on the caller's class and on every subclass of it ( java
  `this.m( .. )` ), so any call on a receiver kbgen could not type became one :
  ruby `serializer.new( .. )` in Discourse `ApplicationController#serialize_data`
  reached the `new` action of `UserApiKeysController`, and its 21 `params`
  reads were user inputs of `TagsController#update_notifications`
  ( OrenGitHub/dhscanner.runner#157 ). A call on `this` is a
  `kb_call_method_of_class` fact since parsers 1.1.57 ( the bare call
  `m( .. )`, a method of the class since codegen 1.0.47 ) and goes through
  `callgraph/class_method.pl`, with no string parsing.

## v1.6.0

Targets: dhscanner-kbgen 2.4.0. Ruby sinks and rails handler inputs, no new kb fact.

- `sinks/open_redirects/ruby/rails.pl`: `sinks_open_redirect_ruby_rails/1`,
  a receiverless `redirect_to` in a method ( or its blocks ) of a class whose
  super chain reaches `ActionController.Base`, wired into
  `sinks_open_redirect/1`.
- `sinks/ssrf/ruby/native.pl`: `sinks_ssrf_ruby/1`, the `HTTParty` /
  `RestClient` / `Faraday` verbs, `Net.HTTP.get / get_response / post /
  post_form / start` and `OAuth2.Client.new.auth_code.get_token`, wired into
  `sinks_ssrf/1`. Building a connection ( `Faraday.new`, `Net.HTTP.new` ) is
  not a request.
- `endpoints/ruby/rails.pl`: `endpoints_user_input_of_handler_rails/2`, the
  `params` calls of a rails action and of the methods it reaches within 10
  hops ( the reach bound of a sink query ), a new `host_calls` entry : the
  queryengine handlers template reads it instead of
  `endpoints_user_input_of_method_rails/2`, so a `params` read in a private
  helper is a user input of the action.
- Chatwoot ( parsers 1.1.56 / codegen 1.0.47 ) : 39 redirect sinks, 97 ssrf
  sinks ; `instagram/callbacks#show` has 7 inputs ( was 1 ) and
  `params[:error]` flows into its `redirect_to` ( OrenGitHub/dhscanner.runner#154,
  #156 ).

## v1.5.0

Targets: dhscanner-kbgen 2.4.0. Needs parsers 1.1.55 / codegen 1.0.46 /
fronts rb a43bb34 for the Discourse numbers ( a `params` vcall, hash keys,
dotted class names, def-less classes in the kb ).

- `callgraph/class_method.pl`: two edges through `callgraph_java_lookup/3`.
  A call on a class ( `kb_call_method_of_class`, `new` looks up
  `initialize` ) reaches that method of the class or its nearest 1st party
  super. A receiverless call ( implicit self ) reaches the method of exactly
  that name in the caller's own class ( or a 1st party super ), climbing
  out of blocks ( `callgraph_enclosing_method/2` ). No language check : a
  structural heuristic. Discourse : reachable calls 13,745 -> 30,414, sqli
  handlers 4 -> 23.
- `dataflow/api.pl`: arg i of such a call flows into param i.
- `endpoints/ruby/rails.pl`: `endpoints_user_input_rails/1`, a `params`
  call in a method ( or its blocks ) of a class whose super chain reaches
  the 3rd party `ActionController.Base`, wired into `endpoints_user_input/1`,
  and `endpoints_user_input_of_method_rails/2` ( new in `host_calls/1` ) for
  the queryengine handlers template. Discourse : 665 handlers, 1,718 inputs.
- `AGENTS.md`: no string parsing of kb atoms in a catalog ; prefer a
  structural heuristic to a language check.

## v1.4.0

Targets: dhscanner-kbgen 2.4.0.

- `callgraph/reach.pl`: a 5th one-hop edge, from a caller to a lambda passed
  as an argument of a call site in its body ( `kb_arg_i_for_call` of a
  callable ). A ruby block is that lambda : the parsers lower
  `json_result(@category) do |cat| ... end` to a call whose last arg is the
  block ( parsers 1.1.54 ). JS callbacks ( `arr.forEach(x => ...)` ) take the
  edge too. An over approximation : the callee is assumed to call it.
  Discourse : reachable call sites over the 1,290 handlers 10,026 -> 13,745,
  `categories#update` 2 -> 30.
- `tests/fixtures/callgraph/reach.pl`: a ruby block section.

## v1.3.0

Targets: dhscanner-kbgen 2.4.0.

- `sinks/db/ruby/mini_sql.pl`: `sinks_sqli_ruby_mini_sql/1`, raw sql sent
  through the mini_sql gem, wired into `sinks_sqli/1`. A connection is a top
  level name ( `::DB = MiniSqlMultisiteConnection.instance` ) whose value is
  a `new` / `get` / `instance` of one of the gem's 8 connection classes, or
  of a 1st party subclass of one ( `kb_class_has_3rd_party_super` ), and the
  sink is any of its 9 sql methods ( `mini_sql_sql_arg/2` records the sql
  argument, `query_decorator` takes it 2nd ). Exact atoms only. Needs the
  ruby front / parsers / codegen of OrenGitHub/dhscanner.runner#146, which
  bind `DB` to its file and keep the qualified super name. Discourse : 1,152
  sinks, every `DB.<sql method>` call ( runner #142 ).
- `tests/fixtures/sinks/db/ruby/mini_sql.pl`

## v1.2.0

Targets: dhscanner-kbgen 2.4.0.

queryengine drops its utils.pl ( the CVE-detection queries behind
`/querycheck` ) ; what the kbapi templates still need moves here.

- `callgraph/reach.pl`: `callgraph_reaches_call_bounded/3`, the bounded
  breadth-first call-site closure behind kbapi
  `SelectControlFlowReachableSinks`. It was queryengine's
  `utils_control_flow_reaches_call_bounded/4` ( the unused `Visited`
  argument is dropped ) ; same answers.
- `endpoints/nodejs/nextjs.pl`: `atom_concat/3` instead of the host's
  `endswith/2`. The catalogs now call nothing outside SWI and the KB.
- `tests/host.pl`: `host_calls/1` is now the predicates the kbapi templates
  call ; the predicates only utils.pl called stay defined.

## v1.1.0

Targets: dhscanner-kbgen 2.4.0.

- `api.pl` moves here from queryengine: the root, including the six family
  `api.pl` files in the same order. queryengine includes `'predicates/api'`
  instead of keeping its own copy. The load gate now loads this root, so
  the family load order has one source.
- `tests/fixtures/api.pl`

No catalog changes. Hosts that still ship their own `api.pl` keep working.

## v1.0.0

Targets: dhscanner-kbgen 2.4.0.

The `predicates/` tree of dhscanner.service.queryengine at `b019685`, moved
here with its history ( OrenGitHub/dhscanner.runner#143 ). The 38 catalog
files are unchanged. New in this repo:

- `tests/check.pl`: load gate ( no load warnings, every file wired into its
  family `api.pl`, no undefined calls, every `host_calls/1` predicate defined )
  and fixture runner
- `tests/kb_schema.pl`: the kbgen 2.4.0 fact vocabulary
- `tests/host.pl`: the queryengine interface ( the predicates it calls, and
  `endswith/2`, which it lends )
- `tests/fixtures/`: one fixture per catalog file
- CI on every PR ( no secrets, read-only token ), `CONTRIBUTING.md`, `CODEOWNERS`

Known issues, kept as is so that v1.0.0 matches queryengine's tree:

- `sinks_has_prepared_statement_fqn_{golang_gorm,nodejs_prisma}/1` read
  `kb_has_fqn/2`, which kbgen never emits ( `known_undefined/1` in
  `tests/check.pl` ). Nothing calls them. `sinks/db/golang/gorm.pl` has
  nothing else, so its fixture has no cases ( `fixture_exempt/1` ).
- `endpoints/nodejs/nextjs.pl` calls the host helper `endswith/2` ( fixed
  in v1.2.0 ).
- `auth/nodejs/native.pl` and `auth/common.pl` define derived predicates
  named `kb_gated_return_null/1` and `kb_gated_return_on_comparison/4`,
  which belong to the KB's `kb_` prefix.
