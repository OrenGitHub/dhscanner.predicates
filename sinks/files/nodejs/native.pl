:- style_check(-singleton).

% -----------------------------------------------------------------------------
% Node file system sinks : `fs`, `fs/promises`, `fs.promises` and `fs-extra`
% ( its own api and its `fs` re-export, `fs-extra.fs.readFile` ) . A read or
% a delete is the call ; a write is its path arg ( arg 0 ) , or the
% destination ( arg 1 ) of a copy / move / rename .
% -----------------------------------------------------------------------------

sinks_arbitrary_file_read_nodejs(Call) :-
    nodejs_file_read_fqn(Fqn),
    kb_call_resolved(Call, Fqn).

sinks_arbitrary_file_write_nodejs(Arg) :-
    nodejs_file_write_fqn(Fqn, I),
    kb_call_resolved(Call, Fqn),
    kb_arg_i_for_call(Arg, I, Call).

sinks_arbitrary_file_deletion_nodejs(Call) :-
    nodejs_file_delete_fqn(Fqn),
    kb_call_resolved(Call, Fqn).

nodejs_fs_module('fs').
nodejs_fs_module('node:fs').
nodejs_fs_module('fs/promises').
nodejs_fs_module('node:fs/promises').
nodejs_fs_module('fs.promises').
nodejs_fs_module('fs-extra').
nodejs_fs_module('fs-extra.fs').
nodejs_fs_module('fs-extra.promises').

nodejs_fs_read_function(readFile).
nodejs_fs_read_function(readFileSync).
nodejs_fs_read_function(createReadStream).
nodejs_fs_read_function(readJson).
nodejs_fs_read_function(readJsonSync).
nodejs_fs_read_function(readJSON).

nodejs_fs_write_function(writeFile, 0).
nodejs_fs_write_function(writeFileSync, 0).
nodejs_fs_write_function(appendFile, 0).
nodejs_fs_write_function(appendFileSync, 0).
nodejs_fs_write_function(createWriteStream, 0).
nodejs_fs_write_function(outputFile, 0).
nodejs_fs_write_function(outputFileSync, 0).
nodejs_fs_write_function(writeJson, 0).
nodejs_fs_write_function(writeJsonSync, 0).
nodejs_fs_write_function(outputJson, 0).
nodejs_fs_write_function(copyFile, 1).
nodejs_fs_write_function(copyFileSync, 1).
nodejs_fs_write_function(copy, 1).
nodejs_fs_write_function(copySync, 1).
nodejs_fs_write_function(move, 1).
nodejs_fs_write_function(moveSync, 1).
nodejs_fs_write_function(rename, 1).
nodejs_fs_write_function(renameSync, 1).

nodejs_fs_delete_function(unlink).
nodejs_fs_delete_function(unlinkSync).
nodejs_fs_delete_function(rm).
nodejs_fs_delete_function(rmSync).
nodejs_fs_delete_function(rmdir).
nodejs_fs_delete_function(rmdirSync).
nodejs_fs_delete_function(remove).
nodejs_fs_delete_function(removeSync).
nodejs_fs_delete_function(emptyDir).
nodejs_fs_delete_function(emptyDirSync).

% the fqns are spelled out ( module, `.`, function ) : no parsing of kb atoms
nodejs_file_read_fqn(Fqn) :-
    nodejs_fs_module(M), nodejs_fs_read_function(F), atomic_list_concat([M, F], '.', Fqn).
nodejs_file_write_fqn(Fqn, I) :-
    nodejs_fs_module(M), nodejs_fs_write_function(F, I), atomic_list_concat([M, F], '.', Fqn).
nodejs_file_delete_fqn(Fqn) :-
    nodejs_fs_module(M), nodejs_fs_delete_function(F), atomic_list_concat([M, F], '.', Fqn).
