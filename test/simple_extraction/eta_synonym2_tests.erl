-module(eta_synonym2_tests).
-include_lib("eunit/include/eunit.hrl").

use_test() ->
  {pair, F1, F2} = eta_synonym2:use(eta_synonym2:v()),
  ?assertEqual(10, tnat:conv(F1(eta_synonym2:nine()))),
  ?assertEqual(10, tnat:conv(F2(eta_synonym2:one(), eta_synonym2:nine()))).
