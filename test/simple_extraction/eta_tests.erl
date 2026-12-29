-module(eta_tests).

-include_lib("eunit/include/eunit.hrl").

t_local_lam1_test() ->
  ?assertEqual({'S', {'S', 'O'}}, eta:t_local_lam1('O')).

t_local_lam2_test() ->
  ?assertEqual(
     {pair, {pair, 'O', 'O'}, 'O'},
     eta:t_local_lam2('O')).

t_apply_var1_test() ->
  ?assertEqual(2, eta:t_apply_var1(fun(A) -> A + 1 end, 0)).

t_apply_var2_test() ->
  ?assertEqual(3, eta:t_apply_var2(fun erlang:'+'/2, 1, 1)).

t_local_eta_test() ->
  ?assertEqual({pair, {pair, 1, 1}, 2}, eta:t_local_eta(1, 2)).

t_bound_by_case1_test() ->
  {pair, F1, G1} = eta:t_bound_by_case1({case1, fun(_, _) -> true end}),
  ?assert(F1('O')),
  ?assert(G1),
  {pair, F2, G2} = eta:t_bound_by_case1({case2, fun(_, _, _) -> true end}),
  ?assert(F2('O')),
  ?assert(G2).

t_bound_by_case2_test() ->
  {pair, F1, G1} = eta:t_bound_by_case2(
                     {case1, fun(_, _) -> true end},
                     'O'),
  ?assert(F1('O')),
  ?assert(G1('O', 'O')),
  {pair, F2, G2} = eta:t_bound_by_case2(
                     {case2, fun(_, _, _) -> true end},
                     'O'),
  ?assert(F2('O')),
  ?assert(G2('O', 'O')).

nullary_test() ->
  ?assertEqual('O', eta:zero()),
  ?assertEqual({'S', 'O'}, eta:one()).
