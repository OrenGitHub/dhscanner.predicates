:- style_check(-singleton).

% -----------------------------------------------------------------------------
% dataflow_edge_field( Value, Read )
%
% A value one method of a class writes to a field of `this` flows to every
% read of that field of `this` in the class's methods ( context insensitive,
% `kb_field_write_of_class/3` + `kb_field_read_of_class/3`, kbgen >= 2.14.0 ) :
%
%   public function __construct( $path ) { $this->path = $path; }    Value
%   public function handle() { return file_get_contents( $this->path ); }   Read
% -----------------------------------------------------------------------------

:- dynamic kb_field_write_of_class/3.
:- dynamic kb_field_read_of_class/3.

dataflow_edge_field(Value, Read) :-
    kb_field_write_of_class(Value, Field, Class),
    kb_field_read_of_class(Read, Field, Class).
