-module(custom_tests).
-include_lib("eunit/include/eunit.hrl").

t_call_custom_test() ->
  ?assertEqual(2, custom:t_call_custom(1)).

constr_pair_test() ->
  ?assertEqual({1, 1}, custom:constr_pair(1)).

match_pair_test() ->
  ?assertEqual(1, custom:match_pair({1, 2})).

constr_list_test() ->
  ?assertEqual([1, 1, 1], custom:constr_list(1)).

mylen_test() ->
  ?assertEqual({'S', {'S', {'S', {'S', 'O'}}}}, custom:mylen([1, 2, 3, 4])).

t_bool_ops_test() ->
  ?assertEqual(false, custom:t_bool_ops(true, true)),
  ?assertEqual(true, custom:t_bool_ops(false, true)).
