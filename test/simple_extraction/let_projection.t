A single-branch case as a let-bound value is a statement sequence and
must be wrapped in [begin ... end]; without the block the let-bound
variable receives the whole scrutinee instead of the field, and the field
is evaluated and discarded.  Expected: the two fields of [mkP2 3 7].

  $ . ./env.sh

  $ rocq compile -I $TESTDIR let_projection.v

  $ unglue_erl.exe let_projection.gluerl
  let_projection

Compile:

  $ erlc -W tnat.erl let_projection.erl let_projection_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(let_projection_tests), erlang:halt()."
    2 tests passed.
