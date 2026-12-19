:- style_check(-singleton).

% -----------------------------------------------------------------------------
% dataflow_inter_callee_laravel_job( Call, Constructor )
%
% A Laravel job's static `dispatch` family ( trait
% `Illuminate\Foundation\Bus\Dispatchable` : `new static( ...$arguments )` )
% passes its args, in order, to the job's constructor :
%
%   ExportReport::dispatch( $company, $path );                     Call
%   public function __construct( Company $company, string $path )  Constructor
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_1st_party_imported_name/4.

dataflow_inter_callee_laravel_job(Call, Constructor) :-
    kb_call_method_of_1st_party_imported_name(Call, Dispatch, Name, File),
    callgraph_laravel_dispatch(Dispatch),
    kb_class_def(Class, Name, File),
    callgraph_java_lookup(Class, '__construct', Constructor).
