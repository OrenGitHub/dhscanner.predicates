:- style_check(-singleton).

:- dynamic kb_param_has_resolved_type/2.

% dataflow_scalar_input( Param ) : a param declared with a scalar type ( an
% id, a number, a flag, a date ). An endpoint that binds its params by their
% declared type rejects a request whose value does not parse, so such a user
% input cannot carry text : no path, no url, no query. It still chooses which
% record is read ( a DBRead sink, ie IDOR ), but it cannot inject into any
% other sink. The parsers resolve these types to stable fqns ( c#
% `CsParserActions.instrumentedNativeTypes` ) :
%
%     public ActionResult DeleteLyrics( [FromRoute] Guid itemId )    'System.Guid'
dataflow_scalar_input(Param) :-
    kb_param_has_resolved_type(Param, Type),
    dataflow_scalar_type(Type).

% c# : the scalar types of System ( the keywords int, bool, .. are aliases of them )
dataflow_scalar_type('System.Guid').
dataflow_scalar_type('System.DateTime').
dataflow_scalar_type('System.DateTimeOffset').
dataflow_scalar_type('System.DateOnly').
dataflow_scalar_type('System.TimeOnly').
dataflow_scalar_type('System.TimeSpan').
dataflow_scalar_type('System.Boolean').
dataflow_scalar_type('System.Byte').
dataflow_scalar_type('System.SByte').
dataflow_scalar_type('System.Int16').
dataflow_scalar_type('System.UInt16').
dataflow_scalar_type('System.Int32').
dataflow_scalar_type('System.UInt32').
dataflow_scalar_type('System.Int64').
dataflow_scalar_type('System.UInt64').
dataflow_scalar_type('System.Single').
dataflow_scalar_type('System.Double').
dataflow_scalar_type('System.Decimal').
