-module(eta_prim_record_tests).
-include_lib("eunit/include/eunit.hrl").

use_test() ->
  {pair, F1, R2} = eta_prim_record:use(eta_prim_record:v()),
  ?assertEqual(10, tnat:conv(F1(eta_prim_record:nine()))),
  ?assertEqual(13, tnat:conv(R2)).
