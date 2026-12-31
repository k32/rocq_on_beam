-module(mutual_fix_tests).
-include_lib("eunit/include/eunit.hrl").

t_mutual_fix_test() ->
  ?assertEqual({'S', 'O'}, extr:t_mutual_fix({'S', {'S', 'O'}})).
