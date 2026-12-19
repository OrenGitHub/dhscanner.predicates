:- style_check(-singleton).

% -----------------------------------------------------------------------------
% callgraph_value_method_callee( Call, Callee )
%
% A method called on a value that holds an instance of a 1st party class
% ( `utils_value_of_class_php/2` : a typed param, a field, a relation, what
% a resolved call returns ) runs that class's method :
%
%   public function handle( $event ) {
%       $event->post->author->notify();          --> User.notify
%   }
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_value/3.

callgraph_value_method_callee(Call, Callee) :-
    kb_call_method_of_value(Call, Method, Receiver),
    utils_value_of_class_php(Receiver, Class),
    callgraph_java_lookup(Class, Method, Callee).

callgraph_value_method(Caller, Callee) :-
    kb_called_from(Call, Caller),
    callgraph_value_method_callee(Call, Callee).
