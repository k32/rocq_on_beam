-module(eta_synonym_tests).
-include_lib("eunit/include/eunit.hrl").

use_test() ->
  {pair, F1, F2} = eta_synonym:use(eta_synonym:v()),
  ?assertEqual(10, tnat:conv(F1(eta_synonym:nine()))),
  ?assertEqual(10, tnat:conv(F2(eta_synonym:one(), eta_synonym:nine()))).
