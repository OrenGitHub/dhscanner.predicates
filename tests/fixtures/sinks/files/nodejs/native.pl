% fixture : sinks/files/nodejs/native.pl

% import { readFile, writeFile } from 'fs/promises'

% await readFile( path )
kb_call_resolved(startloc_12_9_endloc_12_27_src_slash_routes_slash_files_dot_ts, 'fs/promises.readFile').

% await writeFile( path, data ) : the sink is the path arg
kb_call_resolved(startloc_13_9_endloc_13_34_src_slash_routes_slash_files_dot_ts, 'fs/promises.writeFile').
kb_arg_i_for_call(startloc_13_19_endloc_13_23_src_slash_routes_slash_files_dot_ts, 0, startloc_13_9_endloc_13_34_src_slash_routes_slash_files_dot_ts).
kb_arg_i_for_call(startloc_13_25_endloc_13_29_src_slash_routes_slash_files_dot_ts, 1, startloc_13_9_endloc_13_34_src_slash_routes_slash_files_dot_ts).

% readFileSync( path ) from 'fs' : a read too
kb_call_resolved(startloc_14_9_endloc_14_31_src_slash_routes_slash_files_dot_ts, 'fs.readFileSync').
% fs.writeFileSync( path, data ) : its path arg is a write sink
kb_call_resolved(startloc_15_9_endloc_15_38_src_slash_routes_slash_files_dot_ts, 'fs.writeFileSync').
kb_arg_i_for_call(startloc_15_25_endloc_15_29_src_slash_routes_slash_files_dot_ts, 0, startloc_15_9_endloc_15_38_src_slash_routes_slash_files_dot_ts).

must(sinks_arbitrary_file_read_nodejs(startloc_12_9_endloc_12_27_src_slash_routes_slash_files_dot_ts)).
must(sinks_arbitrary_file_write_nodejs(startloc_13_19_endloc_13_23_src_slash_routes_slash_files_dot_ts)).
% wired into the family api
must(sinks_arbitrary_file_read(startloc_12_9_endloc_12_27_src_slash_routes_slash_files_dot_ts)).
must(sinks_arbitrary_file_write(startloc_13_19_endloc_13_23_src_slash_routes_slash_files_dot_ts)).

% the data arg of writeFile is not the path
must_not(sinks_arbitrary_file_write_nodejs(startloc_13_25_endloc_13_29_src_slash_routes_slash_files_dot_ts)).
% the write call itself is not the sink, its path arg is
must_not(sinks_arbitrary_file_write_nodejs(startloc_13_9_endloc_13_34_src_slash_routes_slash_files_dot_ts)).
must(sinks_arbitrary_file_read_nodejs(startloc_14_9_endloc_14_31_src_slash_routes_slash_files_dot_ts)).
must(sinks_arbitrary_file_write_nodejs(startloc_15_25_endloc_15_29_src_slash_routes_slash_files_dot_ts)).
% writing is not reading
must_not(sinks_arbitrary_file_read_nodejs(startloc_13_9_endloc_13_34_src_slash_routes_slash_files_dot_ts)).

% const fs = require( 'fs-extra' )
% await fs.readFile( backupPath, 'utf8' )
kb_call_resolved(startloc_20_9_endloc_20_40_src_slash_routes_slash_files_dot_ts, 'fs-extra.readFile').
% await fs.remove( path.join( dir, name ) ) : a delete
kb_call_resolved(startloc_21_9_endloc_21_45_src_slash_routes_slash_files_dot_ts, 'fs-extra.remove').
% await fs.move( src, dest ) : the destination is the write sink
kb_call_resolved(startloc_22_9_endloc_22_30_src_slash_routes_slash_files_dot_ts, 'fs-extra.move').
kb_arg_i_for_call(startloc_22_17_endloc_22_20_src_slash_routes_slash_files_dot_ts, 0, startloc_22_9_endloc_22_30_src_slash_routes_slash_files_dot_ts).
kb_arg_i_for_call(startloc_22_22_endloc_22_26_src_slash_routes_slash_files_dot_ts, 1, startloc_22_9_endloc_22_30_src_slash_routes_slash_files_dot_ts).
% const { fs } = require( 'fs-extra' ) style re-export : fs-extra.fs.readFile
kb_call_resolved(startloc_23_9_endloc_23_33_src_slash_routes_slash_files_dot_ts, 'fs-extra.fs.readFile').
% fs.pathExists( p ) : no read, no write
kb_call_resolved(startloc_24_9_endloc_24_30_src_slash_routes_slash_files_dot_ts, 'fs-extra.pathExists').

must(sinks_arbitrary_file_read_nodejs(startloc_20_9_endloc_20_40_src_slash_routes_slash_files_dot_ts)).
must(sinks_arbitrary_file_deletion_nodejs(startloc_21_9_endloc_21_45_src_slash_routes_slash_files_dot_ts)).
must(sinks_arbitrary_file_deletion(startloc_21_9_endloc_21_45_src_slash_routes_slash_files_dot_ts)).
must(sinks_arbitrary_file_write_nodejs(startloc_22_22_endloc_22_26_src_slash_routes_slash_files_dot_ts)).
must(sinks_arbitrary_file_read_nodejs(startloc_23_9_endloc_23_33_src_slash_routes_slash_files_dot_ts)).
must_not(sinks_arbitrary_file_write_nodejs(startloc_22_17_endloc_22_20_src_slash_routes_slash_files_dot_ts)).
must_not(sinks_arbitrary_file_read_nodejs(startloc_24_9_endloc_24_30_src_slash_routes_slash_files_dot_ts)).
must_not(sinks_arbitrary_file_deletion_nodejs(startloc_24_9_endloc_24_30_src_slash_routes_slash_files_dot_ts)).
must_not(sinks_arbitrary_file_deletion_nodejs(startloc_20_9_endloc_20_40_src_slash_routes_slash_files_dot_ts)).
