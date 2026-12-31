-module(block_scrutinee_tests).
-include_lib("eunit/include/eunit.hrl").

scrut_case_test() ->
  ?assertEqual(12, tnat:conv(block_scrutinee:scrut_case(block_scrutinee:v()))).

scrut_let_test() ->
  ?assertEqual(18, tnat:conv(block_scrutinee:scrut_let(block_scrutinee:three()))).
