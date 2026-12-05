% fixture : sinks/files/golang/native.pl

% os.Remove( path )
kb_call_resolved(startloc_30_2_endloc_30_20_cmd_slash_server_slash_main_dot_go, 'os.Remove').

% os.RemoveAll( path ) : not in the catalog
kb_call_resolved(startloc_31_2_endloc_31_23_cmd_slash_server_slash_main_dot_go, 'os.RemoveAll').
% os.Open( path ) : opening is not deleting
kb_call_resolved(startloc_32_2_endloc_32_18_cmd_slash_server_slash_main_dot_go, 'os.Open').
% os.ReadFile( name )
kb_call_resolved(startloc_33_7_endloc_33_27_cmd_slash_server_slash_main_dot_go, 'os.ReadFile').
% os.Stat( path ) : not a read of the content
kb_call_resolved(startloc_34_7_endloc_34_23_cmd_slash_server_slash_main_dot_go, 'os.Stat').
% os.WriteFile( out, data, 0o600 )
kb_call_resolved(startloc_35_2_endloc_35_35_cmd_slash_server_slash_main_dot_go, 'os.WriteFile').
kb_arg_i_for_call(startloc_35_15_endloc_35_18_cmd_slash_server_slash_main_dot_go, 0, startloc_35_2_endloc_35_35_cmd_slash_server_slash_main_dot_go).
kb_arg_i_for_call(startloc_35_20_endloc_35_24_cmd_slash_server_slash_main_dot_go, 1, startloc_35_2_endloc_35_35_cmd_slash_server_slash_main_dot_go).

must(sinks_arbitrary_file_deletion_golang(startloc_30_2_endloc_30_20_cmd_slash_server_slash_main_dot_go)).
% wired into the family api
must(sinks_arbitrary_file_deletion(startloc_30_2_endloc_30_20_cmd_slash_server_slash_main_dot_go)).

must_not(sinks_arbitrary_file_deletion_golang(startloc_31_2_endloc_31_23_cmd_slash_server_slash_main_dot_go)).
must_not(sinks_arbitrary_file_deletion_golang(startloc_32_2_endloc_32_18_cmd_slash_server_slash_main_dot_go)).
must_not(sinks_arbitrary_file_deletion(startloc_32_2_endloc_32_18_cmd_slash_server_slash_main_dot_go)).

% reads : os.Open, os.ReadFile ; not os.Stat
must(sinks_arbitrary_file_read_golang(startloc_32_2_endloc_32_18_cmd_slash_server_slash_main_dot_go)).
must(sinks_arbitrary_file_read(startloc_33_7_endloc_33_27_cmd_slash_server_slash_main_dot_go)).
must_not(sinks_arbitrary_file_read_golang(startloc_34_7_endloc_34_23_cmd_slash_server_slash_main_dot_go)).

% writes : the path arg ( arg 0 ), not the data
must(sinks_arbitrary_file_write(startloc_35_15_endloc_35_18_cmd_slash_server_slash_main_dot_go)).
must_not(sinks_arbitrary_file_write_golang(startloc_35_20_endloc_35_24_cmd_slash_server_slash_main_dot_go)).
