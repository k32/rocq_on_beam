-module(eta_let_tests).
-include_lib("eunit/include/eunit.hrl").

t_let_test() ->
  {pair, F1, R2} = eta_let:t_let(eta_let:v()),
  ?assertEqual(10, tnat:conv(F1(eta_let:nine()))),
  ?assertEqual(10, tnat:conv(R2)).
