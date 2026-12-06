:- style_check(-singleton).

% -----------------------------------------------------------------------------
% Go file sinks ( package os ) :
%
%   read     -> `sinks_arbitrary_file_read_golang( Call )`
%   write    -> `sinks_arbitrary_file_write_golang( Arg )`  ( the path arg,
%               same convention as `sinks/files/java/native.pl` )
%   delete   -> `sinks_arbitrary_file_deletion_golang( Call )`
%
% `os.OpenFile( path, flag, perm )` reads or writes depending on its flag,
% which the kb doesn't keep, so it is listed as a read ( as python's `open` ).
% -----------------------------------------------------------------------------

sinks_arbitrary_file_read_golang(Call) :-
    kb_call_resolved(Call, Fqn),
    golang_file_read_fqn(Fqn).

sinks_arbitrary_file_write_golang(Arg) :-
    kb_arg_i_for_call(Arg, I, Call),
    kb_call_resolved(Call, Fqn),
    golang_file_write_fqn(Fqn, I).

sinks_arbitrary_file_deletion_golang(Call) :-
    kb_call_resolved(Call, 'os.Remove').

golang_file_read_fqn('os.Open').
golang_file_read_fqn('os.OpenFile').
golang_file_read_fqn('os.ReadFile').

% the path is arg 0
golang_file_write_fqn('os.WriteFile', 0).
golang_file_write_fqn('os.Create', 0).
