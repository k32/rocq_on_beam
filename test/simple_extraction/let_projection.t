A single-branch case as a let-bound value is a statement sequence and
must be wrapped in [begin ... end]; without the block the let-bound
variable receives the whole scrutinee instead of the field, and the field
is evaluated and discarded.  Expected: the two fields of [mkP2 3 7].

  $ . ./env.sh

  $ rocq compile -I $TESTDIR let_projection.v

  $ unglue_erl.exe let_projection.gluerl
  let_projection

  $ erlc -W tnat.erl let_projection.erl

  $ erl -noshell -eval 'R = try {tnat:conv(let_projection:getboth(let_projection:v())), tnat:conv(let_projection:getboth2(let_projection:v()))} catch C:E -> {C, E} end, io:format("~p~n", [R]), halt().'
  {{pair,3,7},{pair,3,7}}

