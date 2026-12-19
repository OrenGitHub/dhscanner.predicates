% fixture : dataflow/fields.pl

% class ExportReport { __construct( $path ) { $this->path = $path; }  handle() { file_get_contents( $this->path ); } }
kb_field_write_of_class(startloc_21_22_endloc_21_27_app_slash_Jobs_slash_ExportReport_dot_php, 'path', startloc_9_7_endloc_9_18_app_slash_Jobs_slash_ExportReport_dot_php).
kb_field_read_of_class(startloc_32_27_endloc_32_38_app_slash_Jobs_slash_ExportReport_dot_php, 'path', startloc_9_7_endloc_9_18_app_slash_Jobs_slash_ExportReport_dot_php).
% class Other { show() { $this->path; } } : another class's field of that name
kb_field_read_of_class(startloc_52_9_endloc_52_20_app_slash_Jobs_slash_ExportReport_dot_php, 'path', startloc_50_7_endloc_50_12_app_slash_Jobs_slash_ExportReport_dot_php).

% the kb's own edge into `this` for that write ( the object holds the value )
kb_class_def(startloc_9_7_endloc_9_18_app_slash_Jobs_slash_ExportReport_dot_php, 'ExportReport', 'app/Jobs/ExportReport.php').
kb_dataflow_edge(startloc_21_22_endloc_21_27_app_slash_Jobs_slash_ExportReport_dot_php, startloc_9_7_endloc_9_18_app_slash_Jobs_slash_ExportReport_dot_php).

must_not(dataflow_edge(startloc_21_22_endloc_21_27_app_slash_Jobs_slash_ExportReport_dot_php, startloc_9_7_endloc_9_18_app_slash_Jobs_slash_ExportReport_dot_php)).
must(dataflow_edge_field(startloc_21_22_endloc_21_27_app_slash_Jobs_slash_ExportReport_dot_php, startloc_32_27_endloc_32_38_app_slash_Jobs_slash_ExportReport_dot_php)).
must_not(dataflow_edge_field(startloc_21_22_endloc_21_27_app_slash_Jobs_slash_ExportReport_dot_php, startloc_52_9_endloc_52_20_app_slash_Jobs_slash_ExportReport_dot_php)).
