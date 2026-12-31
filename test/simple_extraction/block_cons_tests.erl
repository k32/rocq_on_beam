-module(block_cons_tests).
-include_lib("eunit/include/eunit.hrl").

cons_case_test() ->
  ?assertEqual([3, 1], tnat:conv(block_cons:cons_case(block_cons:v(), [1]))).
