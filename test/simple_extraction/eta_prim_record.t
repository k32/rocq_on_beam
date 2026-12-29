Record with primitive projections: [g 1] must become an arity-1
closure.  Note: Rocq 9 extracts such record patterns as one [let] per
projected field.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_prim_record.v

  $ unglue_erl.exe eta_prim_record.gluerl
  eta_prim_record

  $ erlc -W tnat.erl eta_prim_record.erl

  $ erl -noshell -eval 'R = try {pair, F1, R2} = eta_prim_record:use(eta_prim_record:v()), {F1(eta_prim_record:nine()), R2} catch error:{badarity, _} -> {error, badarity}; C:E -> {C, E} end, io:format("~p~n", [tnat:conv(R)]), halt().'
  {10,13}

