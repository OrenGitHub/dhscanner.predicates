:- style_check(-singleton).
:- dynamic kb_call_method_of_1st_party_dir_name/4.
:- dynamic kb_class_defined_in_dir/2.
:- dynamic kb_callable_source_body_length/2.

% -----------------------------------------------------------------------------
% callgraph_golang_dispatch( Caller, Callee )
%
% Go method calls whose receiver is typed with a 1st party type, a struct or
% an interface :
%
%   another package   `s.sender.Send( to )` with `sender notify.Sender` : kbgen
%                     ( >= 2.12.0 ) names the type and its package's directory,
%
%     kb_call_method_of_1st_party_dir_name( Call, 'Send', 'Sender', 'notify' )
%     kb_class_def( Class, 'Sender', _ ), kb_class_defined_in_dir( Class, 'notify' )
%
%   same package      `sender.Send( to )` with `sender Sender` : a
%                     `kb_call_method_of_class` fact. A struct's method is
%                     `callgraph/class_method.pl`'s, only an interface's is
%                     dispatched here.
%
% An interface is a class too ( parsers >= 1.1.77 ), whose methods have no
% body and no params, not even the `self` receiver every go method has
% ( 'callgraph_golang_interface/1' ). Go has no `implements` : a type
% implements an interface when it has a method of each of the interface's
% method names ( 'callgraph_golang_implements/2', by name only ). A call on an
% interface goes to the method of that name of each implementor :
%
%     type Sender interface { Send( to string ) error }       Interface
%     type smtpSender struct { .. }
%     func ( s *smtpSender ) Send( to string ) error { .. }   Callee
%     s.sender.Send( to )                                     Call
% -----------------------------------------------------------------------------
callgraph_golang_dispatch(Caller, Callee) :-
    kb_called_from(Call, Caller),
    callgraph_golang_callee(Call, Callee).

% the callee of a go method call, resolved as above
callgraph_golang_callee(Call, Method) :-
    callgraph_golang_receiver_class(Call, Name, Class),
    callgraph_golang_dispatch_class(Class, Dispatched),
    kb_method_of_class(Method, Dispatched),
    kb_method_has_name(Method, Name).

callgraph_golang_receiver_class(Call, Name, Class) :-
    kb_call_method_of_1st_party_dir_name(Call, Name, TypeName, Dir),
    kb_class_def(Class, TypeName, _),
    kb_class_defined_in_dir(Class, Dir).
callgraph_golang_receiver_class(Call, Name, Class) :-
    kb_call_method_of_class(Call, Name, Class),
    callgraph_golang_interface(Class).

callgraph_golang_dispatch_class(Class, Class) :-
    \+ callgraph_golang_interface(Class).
callgraph_golang_dispatch_class(Interface, Class) :-
    callgraph_golang_interface(Interface),
    callgraph_golang_implements(Class, Interface).

% a class with methods, none with a body or a param
callgraph_golang_interface(Class) :-
    once(kb_method_of_class(_, Class)),
    forall(kb_method_of_class(Method, Class), callgraph_golang_interface_method(Method)).

callgraph_golang_interface_method(Method) :-
    kb_callable_source_body_length(Method, 0),
    \+ kb_param_i_of_callable(_, _, Method).

% a type with a method of each of the interface's method names
callgraph_golang_implements(Class, Interface) :-
    kb_class_def(Class, _, _),
    Class \== Interface,
    \+ callgraph_golang_interface(Class),
    forall(( kb_method_of_class(InterfaceMethod, Interface), kb_method_has_name(InterfaceMethod, Name) ),
           ( kb_method_of_class(Method, Class), kb_method_has_name(Method, Name) )).
