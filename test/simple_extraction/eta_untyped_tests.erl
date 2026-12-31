-module(eta_untyped_tests).
-include_lib("eunit/include/eunit.hrl").

r_test() ->
  ?assertEqual(10, tnat:conv(eta_untyped_ok:r())).
