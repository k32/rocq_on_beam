-module(block_nested_let_tests).
-include_lib("eunit/include/eunit.hrl").

nested_test() ->
  ?assertEqual(18, tnat:conv(block_nested_let:nested(block_nested_let:three()))).
