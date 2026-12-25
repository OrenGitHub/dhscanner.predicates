:- style_check(-singleton).

% -----------------------------------------------------------------------------
% callgraph_module_function( Caller, Callee )
%
% A call of a function of a whole required module :
%
%   const dbBackup = require( '../../data/db/backup' );   // backup.js
%   dbBackup.readBackup( frame.options.filename );        // Call
%
% codegen gives a whole module alias the shape of an imported name, so the
% call comes as `kb_call_method_of_1st_party_imported_name( Call, readBackup,
% dbBackup, 'core/server/data/db/backup.js' )` , like a method of an
% imported class. The callee is the module's function of that name : a
% function definition, or a top level variable holding a lambda
% ( `const readBackup = async ( filename ) => { .. }` , exported through
% `module.exports = { readBackup }` ) . Only when the module itself names
% no top level value `dbBackup` : then the import is the module, not an
% exported value of it.
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_1st_party_imported_name/4.
:- dynamic kb_assign_value_to_toplevel_varname/4.
:- dynamic kb_func_def/4.
:- dynamic kb_callable_source_body_length/2.
:- dynamic kb_called_from/2.

callgraph_module_function(Caller, Callee) :-
    kb_called_from(Call, Caller),
    callgraph_module_function_callee(Call, Callee).

% the call bound ( `dataflow_inter_callee/2` binds its args to the callee's params )
callgraph_module_function_callee(Call, Callee) :-
    kb_call_method_of_1st_party_imported_name(Call, Name, Imported, File),
    \+ kb_assign_value_to_toplevel_varname(_, Imported, File, _),
    callgraph_module_callable(File, Name, Callee).

callgraph_module_callable(File, Name, Callee) :-
    kb_func_def(Callee, Name, File, _).

callgraph_module_callable(File, Name, Callee) :-
    kb_assign_value_to_toplevel_varname(Callee, Name, File, _),
    kb_callable_source_body_length(Callee, _).

% -----------------------------------------------------------------------------
% callgraph_module_export_callee( Call, Callee )
%
% A call through a module's exported value ( the parsers lower
% `module.exports = X` to `<dhscanner-instrumentation>[module_exports]( X )`
% and an object property to `[kv]( Key, Value )` , a method to a lambda whose
% param 0 is its name ) :
%
%   // services/themes/storage.js
%   module.exports = { getZip: async ( themeName ) => { .. } };
%   // services/themes/index.js
%   const storage = require( './storage' );
%   module.exports = { api: { getZip: storage.getZip } };
%   // api/endpoints/themes.js
%   const themeService = require( '../../services/themes' );
%   themeService.api.getZip( frame.options.name );       // Call -> the lambda
%
% A member is looked up in the module's exported object ( directly, or held
% by the variable it exports : `const controller = { .. }; module.exports =
% controller` ) ; a member that reads another module's member is followed,
% at most 4 modules deep.
% -----------------------------------------------------------------------------

:- dynamic kb_field_read_of_1st_party_imported_name/4.
:- dynamic kb_call_method_of_value/3.
:- dynamic kb_called_from_script/2.
:- dynamic kb_dataflow_edge/2.
:- dynamic kb_const_string/2.
:- dynamic kb_param_i_of_callable/3.
:- dynamic kb_param_has_name/2.
:- dynamic kb_arg_i_for_call/3.
:- dynamic kb_call_resolved/2.

callgraph_module_export_callee(Call, Callee) :-
    kb_call_method_of_1st_party_imported_name(Call, Name, _, File),
    module_member(File, Name, Value),
    module_callable_of(Value, 4, Callee).

callgraph_module_export_callee(Call, Callee) :-
    kb_call_method_of_value(Call, Name, Receiver),
    module_object_of(Receiver, Object),
    module_object_member(Object, Name, Value),
    module_callable_of(Value, 4, Callee).

callgraph_module_export(Caller, Callee) :-
    kb_called_from(Call, Caller),
    callgraph_module_export_callee(Call, Callee).

% the value a module exports
module_export_value(File, Value) :-
    kb_call_resolved(Exports, '<dhscanner-instrumentation>[module_exports]'),
    kb_called_from_script(Exports, File),
    kb_arg_i_for_call(Value, 0, Exports).

% where a value comes from : itself, or up to 2 data flow edges back
% ( a variable's use <- its declaration <- the value assigned to it )
module_origin(Value, Value).
module_origin(Value, Origin) :- module_origin_step(Value, Origin).
module_origin(Value, Origin) :- module_origin_step(Value, Middle), module_origin_step(Middle, Origin).

% one data flow edge back, never out of a call's result into its args
% ( an object literal is a `dictify` call : its members are no origins of it )
module_origin_step(Value, Origin) :-
    \+ kb_call_resolved(Value, _),
    kb_dataflow_edge(Origin, Value).

module_member(File, Name, Value) :-
    module_export_value(File, Exported),
    module_origin(Exported, Object),
    kb_call_resolved(Object, dictify),
    module_object_member(Object, Name, Value).

% `[kv]( 'name', Value )` , or a method named `name`
module_object_member(Object, Name, Value) :-
    kb_arg_i_for_call(Pair, _, Object),
    kb_call_resolved(Pair, '<dhscanner-instrumentation>[kv]'),
    kb_arg_i_for_call(Key, 0, Pair),
    kb_const_string(Key, Name),
    kb_arg_i_for_call(Value, 1, Pair).
module_object_member(Object, Name, Method) :-
    kb_arg_i_for_call(Method, _, Object),
    kb_param_i_of_callable(First, 0, Method),
    kb_param_has_name(First, Name),
    kb_callable_source_body_length(Method, _).

% the object a receiver stands for : a member of a module read through its
% alias ( `themeService.api` )
module_object_of(Receiver, Object) :-
    kb_field_read_of_1st_party_imported_name(Receiver, Name, _, File),
    module_member(File, Name, Value),
    module_origin(Value, Object),
    kb_call_resolved(Object, dictify).

% the callable a member value is : a lambda ( or a variable holding one ) ,
% or a member of another module it reads ( `storage.getZip` )
module_callable_of(Value, _, Callee) :-
    module_origin(Value, Callee),
    kb_callable_source_body_length(Callee, _).
module_callable_of(Value, Depth, Callee) :-
    Depth > 0,
    kb_field_read_of_1st_party_imported_name(Value, Name, _, File),
    module_member(File, Name, Next),
    Depth1 is Depth - 1,
    module_callable_of(Next, Depth1, Callee).
