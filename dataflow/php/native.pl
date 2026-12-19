:- style_check(-singleton).

% -----------------------------------------------------------------------------
% dataflow_edge_php_native( A, B )
%
% Native php calls whose data moves into an arg or the receiver, not into
% the call's result ( the kb's own edges go args -> result ) :
%
%   file_put_contents( $path, $data );       $data --> $path ( the file now holds $data )
%   $zip = new ZipArchive();
%   $zip->open( $path );                     $path --> $zip  ( the archive is that file )
%   $zip->extractTo( $dir );                 $zip  --> $dir  ( the dir now holds its files )
%
% A path to a file is followed as the file's content : reading the file
% through the path ( `file_get_contents( $path )` ) is then the kb's own
% arg -> result edge.
% -----------------------------------------------------------------------------

:- dynamic kb_arg_i_for_call/3.
:- dynamic kb_call_resolved/2.
:- dynamic kb_call_method_of_value/3.
:- dynamic kb_dataflow_edge/2.

dataflow_edge_php_native(Data, Path) :-
    kb_arg_i_for_call(Data, 1, Call),
    kb_call_resolved(Call, 'file_put_contents'),
    kb_arg_i_for_call(Path, 0, Call).
dataflow_edge_php_native(Path, Zip) :-
    kb_arg_i_for_call(Path, 0, Call),
    kb_call_method_of_value(Call, 'open', Zip),
    dataflow_php_zip_archive(Zip).
dataflow_edge_php_native(Zip, Dir) :-
    kb_call_method_of_value(Call, 'extractTo', Zip),
    dataflow_php_zip_archive(Zip),
    kb_arg_i_for_call(Dir, 0, Call).

% `Zip` holds a `new ZipArchive()`
dataflow_php_zip_archive(Zip) :-
    kb_dataflow_edge(New, Zip),
    kb_call_resolved(New, Constructor),
    memberchk(Constructor, ['.ZipArchive.__construct', 'ZipArchive.__construct']),
    !.
