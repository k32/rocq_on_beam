-module(var_uniq_tests).
-include_lib("eunit/include/eunit.hrl").

t_all_var_suff_unique_test() ->
  ?assertEqual({'Some', {'S', {'S', 'O'}}},
               extr:t_all_var_suff_unique({'S', {'S', 'O'}})).
