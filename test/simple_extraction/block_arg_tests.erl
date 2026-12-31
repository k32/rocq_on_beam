-module(block_arg_tests).
-include_lib("eunit/include/eunit.hrl").

arg_case_test() ->
  ?assertEqual(4, tnat:conv(block_arg:arg_case(block_arg:v()))).

arg_let_test() ->
  ?assertEqual(10, tnat:conv(block_arg:arg_let(block_arg:three()))).
