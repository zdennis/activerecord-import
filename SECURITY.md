# Security Policy

## Supported versions

Security fixes go into the latest release of activerecord-import. Older major versions don't
get fixes, so please upgrade to the latest release.

## Reporting a vulnerability

Please don't open a public issue. Email the details to
[jkowens@gmail.com](mailto:jkowens@gmail.com) instead.

Include the version, the database adapter, and a short script or test that shows the problem.
We'll reply as soon as we can and keep you updated on the fix.

## Scope

activerecord-import builds SQL from your models, column names and values. Values are always
quoted, and so are the model's column names.

Some options take SQL fragments from your code and add them to the statement as written:

* `on_duplicate_key_update` given as a String, or with `:columns` given as a String
* String values in `:conflict_target`, `:constraint_name`, `:index_predicate` and `:condition`
* `:returning` values that aren't columns of the model
* `:post_sql` and `:pre_sql`

These options behave like ActiveRecord's `where("...")` and `order("...")`: building them from
user input is a bug in the application, not a vulnerability in activerecord-import. Reports
that depend on doing so are out of scope.
