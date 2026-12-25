:- style_check(-singleton).

% -----------------------------------------------------------------------------
% Node open redirect sinks : the `Response.redirect` global ( fetch api ) ,
% and express `res.redirect( [ status, ] url )` , a method of the handler's
% untyped `res` param.
% -----------------------------------------------------------------------------

:- dynamic kb_call_method_of_untyped_named_param/3.
:- dynamic kb_param_has_name/2.

sinks_open_redirect_nodejs_response_redirect(Call) :-
    kb_call_resolved(Call, 'nodejs.Response.redirect').

sinks_open_redirect_nodejs_response_redirect(Call) :-
    kb_call_method_of_untyped_named_param(Call, redirect, Res),
    kb_param_has_name(Res, 'res').
