-module(eta_logical_arg_tests).
-include_lib("eunit/include/eunit.hrl").

use_test() ->
  ?assertEqual(1, tnat:conv(eta_logical_arg:use(eta_logical_arg:v()))).
