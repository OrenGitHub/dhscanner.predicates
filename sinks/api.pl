:- style_check(-singleton).

:- [ 'predicates/sinks/files/nodejs/native' ].
:- [ 'predicates/sinks/files/golang/native' ].
:- [ 'predicates/sinks/files/java/native' ].
:- [ 'predicates/sinks/files/python/native' ].
:- [ 'predicates/sinks/ssrf/python/native' ].
:- [ 'predicates/sinks/ssrf/golang/native' ].
:- [ 'predicates/sinks/ssrf/nodejs/native' ].
:- [ 'predicates/sinks/ssrf/java/native' ].
:- [ 'predicates/sinks/ssrf/ruby/native' ].
:- [ 'predicates/sinks/open_redirects/python/tornado' ].
:- [ 'predicates/sinks/open_redirects/python/django' ].
:- [ 'predicates/sinks/open_redirects/nodejs/native' ].
:- [ 'predicates/sinks/open_redirects/java/servlet' ].
:- [ 'predicates/sinks/open_redirects/java/spring' ].
:- [ 'predicates/sinks/open_redirects/ruby/rails' ].
:- [ 'predicates/sinks/db/php/yii' ].
:- [ 'predicates/sinks/db/golang/gorm' ].
:- [ 'predicates/sinks/db/golang/xorm' ].
:- [ 'predicates/sinks/db/nodejs/prisma' ].
:- [ 'predicates/sinks/db/nodejs/typeorm' ].
:- [ 'predicates/sinks/db/nodejs/knex' ].
:- [ 'predicates/sinks/db/java/jpa' ].
:- [ 'predicates/sinks/db/python/django' ].
:- [ 'predicates/sinks/db/ruby/mini_sql' ].
:- [ 'predicates/sinks/rce/golang/native' ].
:- [ 'predicates/sinks/deser/ruby/native' ].
:- [ 'predicates/sinks/files/csharp/native' ].
:- [ 'predicates/sinks/ssrf/csharp/native' ].
:- [ 'predicates/sinks/open_redirects/csharp/aspnet' ].
:- [ 'predicates/sinks/open_redirects/golang/native' ].
:- [ 'predicates/sinks/open_redirects/golang/grafana' ].
:- [ 'predicates/sinks/db/csharp/efcore' ].
:- [ 'predicates/sinks/db/php/eloquent' ].
:- [ 'predicates/sinks/files/php/native' ].
:- [ 'predicates/sinks/ssrf/php/native' ].

sinks_cmd_exec(Call) :- sinks_cmd_exec_golang(Call).

sinks_sqli(Call) :- sinks_sqli_php_yii(Call).
sinks_sqli(Call) :- sinks_sqli_nodejs_prisma(Call).
sinks_sqli(Call) :- sinks_sqli_nodejs_typeorm(Call).
sinks_sqli(Call) :- sinks_sqli_nodejs_knex(Call).
sinks_sqli(Call) :- sinks_sqli_java_jpa(Call).
sinks_sqli(Call) :- sinks_sqli_python_django(Call).
sinks_sqli(Call) :- sinks_sqli_ruby_mini_sql(Call).
sinks_sqli(Call) :- sinks_sqli_csharp(Call).

sinks_db_write(Call) :- sinks_db_write_php_eloquent(Call).

% sinks_db_read( Call ) : `Call` reads rows from the database
sinks_db_read(Call) :- sinks_db_read_golang_xorm(Call).

% sinks_db_write_column( Call, Model, Column, Value ) : `Call` writes `Value`
% to the `Column` of the 1st party `Model` ( the location of its class def )
sinks_db_write_column(Call, Model, Column, Value) :- sinks_db_write_php_eloquent_column(Call, Model, Column, Value).

% sinks_db_read_column( Call, Model, Column ) : `Call` returns the `Column` of
% rows of the 1st party `Model` ( the location of its class def ) ; `'*'` :
% every column
sinks_db_read_column(Call, Model, Column) :- sinks_db_read_php_eloquent_column(Call, Model, Column).

sinks_ssrf(Call) :- sinks_ssrf_python(Call).
sinks_ssrf(Call) :- sinks_ssrf_nodejs_fetch(Call).
sinks_ssrf(Call) :- sinks_ssrf_java(Call).
sinks_ssrf(Call) :- sinks_ssrf_ruby(Call).
sinks_ssrf(Call) :- sinks_ssrf_csharp(Call).
sinks_ssrf(Call) :- sinks_ssrf_php(Call).

% sinks_ssrf_url_arg( Call, Arg ) : the arg of an SSRF sink that holds its
% url. A sink with one is reached only through it ; a sink without one
% ( a language whose catalog says nothing yet ) through any arg.
sinks_ssrf_url_arg(Call, Arg) :- sinks_ssrf_url_arg_php(Call, Arg).
sinks_ssrf_url_arg(Call, Arg) :- sinks_ssrf_url_arg_golang(Call, Arg).
sinks_ssrf_url_arg(Call, Arg) :- sinks_ssrf_url_arg_nodejs(Call, Arg).

% sinks_url_arg( Call, Arg ) : the arg of an SSRF or open redirect sink that
% holds its url. Hosts reach such a sink only through it : the request object
% or a body passed beside the url does not choose where the request ( or the
% browser ) goes.
sinks_url_arg(Call, Arg) :- sinks_ssrf_url_arg(Call, Arg).
sinks_url_arg(Call, Arg) :- sinks_open_redirect_url_arg_golang(Call, Arg).
sinks_url_arg(Call, Arg) :- sinks_open_redirect_url_arg_grafana(Call, Arg).

% sinks_dangerous_arg( Call, Arg ) : the arg a value must reach to make the
% sink dangerous, for a sink that has one : the url of an SSRF or open redirect
% sink, the query text of a SQL sink. Hosts reach such a sink only through it ;
% a sink without one through any arg.
sinks_dangerous_arg(Call, Arg) :- sinks_url_arg(Call, Arg).
sinks_dangerous_arg(Call, Arg) :- sinks_sql_text_arg_java(Call, Arg).
sinks_dangerous_arg(Call, Arg) :- sinks_sql_text_arg_nodejs_knex(Call, Arg).

sinks_http_request(Call) :- sinks_http_request_golang(Call).

sinks_arbitrary_file_read(Call) :- sinks_arbitrary_file_read_nodejs(Call).
sinks_arbitrary_file_read(Call) :- sinks_arbitrary_file_read_express_sendFile(Call).
sinks_arbitrary_file_read(Call) :- sinks_arbitrary_file_read_java(Call).
sinks_arbitrary_file_read(Call) :- sinks_arbitrary_file_read_python(Call).
sinks_arbitrary_file_read(Call) :- sinks_arbitrary_file_read_csharp(Call).
sinks_arbitrary_file_read(Call) :- sinks_arbitrary_file_read_php(Call).
sinks_arbitrary_file_read(Call) :- sinks_arbitrary_file_read_golang(Call).

sinks_arbitrary_file_write(Arg) :- sinks_arbitrary_file_write_nodejs(Arg).
sinks_arbitrary_file_write(Arg) :- sinks_arbitrary_file_write_java(Arg).
sinks_arbitrary_file_write(Arg) :- sinks_arbitrary_file_write_python(Arg).
sinks_arbitrary_file_write(Arg) :- sinks_arbitrary_file_write_csharp(Arg).
sinks_arbitrary_file_write(Arg) :- sinks_arbitrary_file_write_golang(Arg).

sinks_arbitrary_file_deletion(Call) :- sinks_arbitrary_file_deletion_golang(Call).
sinks_arbitrary_file_deletion(Call) :- sinks_arbitrary_file_deletion_nodejs(Call).
sinks_arbitrary_file_deletion(Call) :- sinks_arbitrary_file_deletion_java(Call).
sinks_arbitrary_file_deletion(Call) :- sinks_arbitrary_file_deletion_python(Call).
sinks_arbitrary_file_deletion(Call) :- sinks_arbitrary_file_deletion_csharp(Call).

sinks_open_redirect(Call) :- sinks_open_redirect_python_tornado(Call).
sinks_open_redirect(Call) :- sinks_open_redirect_python_django(Call).
sinks_open_redirect(Call) :- sinks_open_redirect_nodejs_response_redirect(Call).
sinks_open_redirect(Call) :- sinks_open_redirect_java_servlet(Call).
sinks_open_redirect(Call) :- sinks_open_redirect_java_spring(Call).
sinks_open_redirect(Call) :- sinks_open_redirect_ruby_rails(Call).
sinks_open_redirect(Call) :- sinks_open_redirect_csharp_aspnet(Call).
sinks_open_redirect(Call) :- sinks_open_redirect_golang(Call).
sinks_open_redirect(Call) :- sinks_open_redirect_grafana(Call).

sinks_unsafe_deserialization(Call) :- sinks_unsafe_deserialization_ruby(Call).

sinks_has_prepared_statement_fqn(PreparedStatement) :-
    sinks_has_prepared_statement_fqn_golang_gorm(PreparedStatement).
sinks_has_prepared_statement_fqn(PreparedStatement) :-
    sinks_has_prepared_statement_fqn_nodejs_prisma(PreparedStatement).
