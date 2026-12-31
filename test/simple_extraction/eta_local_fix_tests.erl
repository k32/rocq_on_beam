-module(eta_local_fix_tests).
-include_lib("eunit/include/eunit.hrl").

r3_test() ->
  ?assertEqual(8, tnat:conv(eta_local_fix:r3())).
