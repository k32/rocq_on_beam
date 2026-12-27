Same as eta.t's [t_let_match], but the closure selected by the [match]
is a function bound by a constructor pattern.  [f 1] must become an
arity-1 closure.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_let.v

  $ unglue_erl.exe eta_let.gluerl
  eta_let

  $ erlc -W tnat.erl eta_let.erl

  $ erl -noshell -eval 'R = try {pair, F1, R2} = eta_let:t_let(eta_let:v()), {F1(eta_let:nine()), R2} catch error:{badarity, _} -> {error, badarity}; C:E -> {C, E} end, io:format("~p~n", [tnat:conv(R)]), halt().'
  {10,10}
