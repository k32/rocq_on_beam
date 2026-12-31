%% Tests of the extracted finite map with Z keys
%% (my_awesome_lib.fmap.ZM, FMapAVL.Make Z_as_OT).
%%
%% Two layers, both over the interface S of FMapInterface:
%%
%%  - oracle tests, same as regression_tests: every res_F/0 of the Rocq
%%    module returns {F, Cases}, the cases being the ground truth
%%    computed by Rocq itself;
%%  - property-based tests: random maps and keys from a seeded
%%    generator, the extracted map being compared with a model
%%    (maps:map()) through every operation.  A failure reports the
%%    seed, the iteration and the input, so it is reproducible.
-module(fmap_tests).
-include_lib("eunit/include/eunit.hrl").

-define(m, 'my_awesome_lib.fmap').
-define(zm, 'my_awesome_lib.fmap.ZM').
-define(runs, 200).

%% --------------------------------------------------------------------
%% Oracle tests
%% --------------------------------------------------------------------

oracle_test_() ->
    lists:append([oracle(Res) || Res <- oracles()]).

oracles() ->
    lists:sort([Res || {Res, 0} <- ?m:module_info(exports), is_res(Res)]).

is_res(Res) ->
    case atom_to_list(Res) of
        "res_" ++ _ -> true;
        _ -> false
    end.

oracle(Res) ->
    {F, Cases} = ?m:Res(),
    {arity, N} = erlang:fun_info(F, arity),
    [check_oracle(Res, F, N, E) || E <- Cases].

check_oracle(Res, F, N, E) ->
    {Args, Expected} = entry(N, E),
    Name = lists:flatten(io_lib:format("~s(~s)",
                                       [Res,
                                        string:join([io_lib:format("~p", [A]) || A <- Args],
                                                    ", ")])),
    {Name, fun() -> ?assertEqual(Expected, apply(F, Args)) end}.

%% A Rocq tuple (a1, ..., aN, expected) is left-nested
%% ((a1, ..., aN), expected) and extracts to nested Erlang pairs.

entry(N, E) ->
    {args(N, element(1, E)), element(2, E)}.

args(1, T) ->
    [T];
args(N, T) ->
    args(N - 1, element(1, T)) ++ [element(2, T)].

%% --------------------------------------------------------------------
%% Property-based tests: the extracted map against a model
%% --------------------------------------------------------------------

props_test_() ->
    [?_test(prop_build()),
     ?_test(prop_mem_find()),
     ?_test(prop_add()),
     ?_test(prop_remove()),
     ?_test(prop_map()),
     ?_test(prop_mapi()),
     ?_test(prop_map2()),
     ?_test(prop_fold()),
     ?_test(prop_equal()),
     ?_test(prop_sequence())].

prop_build() ->
    seed(1),
    repeat(fun({M, Model} = Ctx) ->
                  check(?zm:elements(M) == sorted(Model), elements, Ctx),
                  check(?zm:cardinal(M) == maps:size(Model), cardinal, Ctx),
                  check(?zm:is_empty(M) == (Model =:= #{}), is_empty, Ctx)
          end).

prop_mem_find() ->
    seed(2),
    repeat(fun({M, Model} = Ctx) ->
                  K = gen_key(),
                  check(?zm:mem(K, M) == maps:is_key(K, Model), mem, {K, Ctx}),
                  Expected = case Model of
                                 #{K := V} -> {value, V};
                                 _ -> 'undefined'
                             end,
                  check(?zm:find(K, M) == Expected, find, {K, Ctx})
          end).

prop_add() ->
    seed(3),
    repeat(fun({M, Model} = Ctx) ->
                  {K, V} = {gen_key(), gen_val()},
                  M1 = ?zm:add(K, V, M),
                  Model1 = Model#{K => V},
                  Ctx1 = {K, V, Ctx},
                  check(?zm:elements(M1) == sorted(Model1), elements, Ctx1),
                  check(?zm:cardinal(M1) == maps:size(Model1), cardinal, Ctx1),
                  K1 = gen_key(),
                  check(?zm:find(K1, M1) == find_model(K1, Model1), find, {K1, Ctx1})
          end).

prop_remove() ->
    seed(4),
    repeat(fun({M, Model} = Ctx) ->
                  K = gen_key(),
                  M1 = ?zm:remove(K, M),
                  Model1 = maps:remove(K, Model),
                  Ctx1 = {K, Ctx},
                  check(?zm:elements(M1) == sorted(Model1), elements, Ctx1),
                  check(?zm:cardinal(M1) == maps:size(Model1), cardinal, Ctx1),
                  check(?zm:mem(K, M1) == false, mem_removed, Ctx1)
          end).

prop_map() ->
    seed(5),
    repeat(fun({M, Model} = Ctx) ->
                  {C, D} = {gen_val(), gen_val()},
                  F = fun(V) -> V * C + D end,
                  Model1 = maps:map(fun(_K, V) -> F(V) end, Model),
                  check(?zm:elements(?zm:map(F, M)) == sorted(Model1), map, {C, D, Ctx})
          end).

prop_mapi() ->
    seed(6),
    repeat(fun({M, Model} = Ctx) ->
                  C = gen_val(),
                  F = fun(K, V) -> K + C * V end,
                  Model1 = maps:map(fun(K, V) -> F(K, V) end, Model),
                  check(?zm:elements(?zm:mapi(F, M)) == sorted(Model1), mapi, {C, Ctx})
          end).

%% [map2] merges two maps: its function sees the bindings of both
%% maps ([undefined] where a key is missing) and drops a key by
%% returning [undefined].  Exercised with a random merge function over
%% the four combinations of presence.
prop_map2() ->
    seed(7),
    repeat(fun(Ctx) ->
                  {A, ModelA} = gen_map(),
                  {B, ModelB} = gen_map(),
                  {Q, R} = {rand:uniform(7), rand:uniform(5)},
                  F = fun({value, X}, {value, Y}) -> case (X + Y) rem Q of
                                                     0 -> 'undefined';
                                                     _ -> {value, X - Y}
                                                   end;
                         ({value, X}, 'undefined') -> case X rem R of
                                                     0 -> 'undefined';
                                                     _ -> {value, -X}
                                                   end;
                         ('undefined', {value, Y}) -> {value, Y};
                         ('undefined', 'undefined') -> 'undefined'
                      end,
                  Keys = lists:usort(maps:keys(ModelA) ++ maps:keys(ModelB)),
                  Expected = lists:sort([ {K, V} || K <- Keys,
                                                 {value, V} <- [F(opt(K, ModelA), opt(K, ModelB))] ]),
                  Ctx1 = {Q, R, ModelA, ModelB, Ctx},
                  check(?zm:elements(?zm:map2(F, A, B)) == Expected, map2, Ctx1),
                  check(?zm:cardinal(?zm:map2(F, A, B)) == length(Expected), map2_cardinal, Ctx1)
          end).

%% The keys are visited in increasing order, the accumulator last.
prop_fold() ->
    seed(8),
    repeat(fun({M, Model} = Ctx) ->
                  C = gen_val(),
                  F = fun(K, V, Acc) -> [K + C * V | Acc] end,
                  Expected = lists:foldl(fun({K, V}, Acc) -> [K + C * V | Acc] end,
                                         [], sorted(Model)),
                  check(?zm:fold(F, M, []) == Expected, fold, {C, Ctx}),
                  G = fun(K, V, Acc) -> Acc * 3 + K - V end,
                  A0 = gen_val(),
                  Expected1 = lists:foldl(fun({K, V}, Acc) -> G(K, V, Acc) end,
                                          A0, sorted(Model)),
                  check(?zm:fold(G, M, A0) == Expected1, fold_acc, {A0, Ctx})
          end).

%% Same keys, and the comparison true on every pair.
prop_equal() ->
    seed(9),
    repeat(fun(Ctx) ->
                  {A, ModelA} = gen_map(),
                  {B, ModelB} = case rand:uniform(3) of
                                  1 -> gen_map();
                                  _ ->
                                      %% Same keys, maybe other values.
                                      Vals = maps:map(fun(_K, _V) -> gen_val() end, ModelA),
                                      {build_tree(maps:to_list(Vals)), Vals}
                              end,
                  Q = rand:uniform(11),
                  F = fun(X, Y) -> (X rem Q) == (Y rem Q) end,
                  Expected = maps:keys(ModelA) == maps:keys(ModelB)
                      andalso lists:all(fun(K) -> F(maps:get(K, ModelA), maps:get(K, ModelB)) end,
                                        maps:keys(ModelA)),
                  Ctx1 = {Q, ModelA, ModelB, Ctx},
                  check(?zm:equal(F, A, B) == Expected, equal, Ctx1)
          end).

%% A random sequence of insertions and removals, observed after each
%% step.
prop_sequence() ->
    seed(10),
    repeat(fun(Ctx) ->
                  Steps = rand:uniform(20),
                  {M, Model} = { ?zm:empty(), #{} },
                  sequence(Steps, M, Model, {[Steps], Ctx})
          end).

sequence(0, _M, _Model, _Ctx) ->
    ok;
sequence(N, M, Model, Ctx) ->
    {K, V} = {gen_key(), gen_val()},
    {M1, Model1} = case rand:uniform(3) of
                       1 -> {?zm:remove(K, M), maps:remove(K, Model)};
                       _ -> {?zm:add(K, V, M), Model#{K => V}}
                   end,
    check(?zm:elements(M1) == sorted(Model1), sequence_elements, {N, K, V, Ctx}),
    check(?zm:cardinal(M1) == maps:size(Model1), sequence_cardinal, {N, K, V, Ctx}),
    K1 = gen_key(),
    check(?zm:mem(K1, M1) == maps:is_key(K1, Model1), sequence_mem, {N, K1, Ctx}),
    check(?zm:find(K1, M1) == find_model(K1, Model1), sequence_find, {N, K1, Ctx}),
    sequence(N - 1, M1, Model1, Ctx).

%% --------------------------------------------------------------------
%% Generators and the model
%% --------------------------------------------------------------------

seed(N) ->
    rand:seed(exsss, {?runs, N, 2026}).

repeat(F) ->
    repeat(?runs, F).

repeat(0, _F) ->
    ok;
repeat(N, F) ->
    F(gen_map()),
    repeat(N - 1, F).

%% A map of up to 12 bindings on keys in [-20, 20], with duplicates
%% (the last binding wins), next to its model.
gen_map() ->
    build(gen_pairs()).

gen_pairs() ->
    [ {gen_key(), gen_val()} || _ <- lists:seq(1, rand:uniform(12)) ].

gen_key() ->
    rand:uniform(41) - 21.

gen_val() ->
    rand:uniform(1001) - 501.

build(Pairs) ->
    { build_tree(Pairs), maps:from_list(Pairs) }.

build_tree(Pairs) ->
    lists:foldl(fun({K, V}, M) -> ?zm:add(K, V, M) end, ?zm:empty(), Pairs).

sorted(Model) ->
    lists:sort(maps:to_list(Model)).

find_model(K, Model) ->
    opt(K, Model).

opt(K, Model) ->
    case Model of
        #{K := V} -> {value, V};
        _ -> 'undefined'
    end.

check(true, _What, _Ctx) ->
    ok;
check(false, What, Ctx) ->
    erlang:error({property_failed, What, Ctx}).
