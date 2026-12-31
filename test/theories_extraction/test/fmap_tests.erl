%% Tests of the extracted finite map with Z keys
%% (my_awesome_lib.fmap.ZM, FMapAVL.Make Z_OT).
%%
%% Two layers, both over the interface S of FMapInterface:
%%
%%  - oracle tests (oracle.erl): every res_F/0 of the Rocq module
%%    returns {F, Cases}, the cases being the ground truth computed by
%%    Rocq itself;
%%  - property-based tests (Proper, a test dependency): random maps
%%    and keys from generators, the extracted map being compared with
%%    a model (maps:map()) through every operation.  A failure is
%%    shrunk to a minimal counterexample, printed with the operation
%%    and what was expected.
%%
%% The properties run through eunit (one test per prop_*/0, see
%% quickcheck/1); they are plain Proper properties, so they also run
%% with any Proper runner.
-module(fmap_tests).
%% proper.hrl first: eunit.hrl defines ?LET too, unless it exists already.
-include_lib("proper/include/proper.hrl").
-include_lib("eunit/include/eunit.hrl").

-define(m, 'my_awesome_lib.fmap').
-define(zm, 'my_awesome_lib.fmap.ZM').
-define(numtests, 200).
-define(probes, lists:seq(-20, 20)).

%% --------------------------------------------------------------------
%% Oracle tests
%% --------------------------------------------------------------------

oracle_test_() ->
    oracle:tests(?m).

%% --------------------------------------------------------------------
%% Property-based tests: the extracted map against a model
%% --------------------------------------------------------------------

props_test_() ->
    [{atom_to_list(Prop), fun() -> quickcheck(Prop) end} || Prop <- props()].

props() ->
    [prop_build, prop_mem_find, prop_add, prop_remove, prop_map, prop_mapi,
     prop_map2, prop_fold, prop_equal, prop_sequence].

%% Runs a property under eunit: Proper's messages (counterexample,
%% shrinking) are buffered, their progress marks dropped, and shown
%% only when the property fails, with the shrunk counterexample.
quickcheck(Prop) ->
    put(proper_output, []),
    OnOutput = fun(".", []) -> ok;
                   ("!", []) -> ok;
                   ("x", []) -> ok;
                   (Format, Args) ->
                       put(proper_output, [io_lib:format(Format, Args) | get(proper_output)])
                end,
    Result = proper:quickcheck(erlang:apply(?MODULE, Prop, []),
                               [{numtests, ?numtests}, long_result, nocolors,
                                {on_output, OnOutput}]),
    Output = lists:flatten(lists:reverse(erase(proper_output))),
    case Result of
        true ->
            ok;
        Counterexample ->
            io:format(user, "~s", [Output]),
            erlang:error({property_failed, Prop, Counterexample})
    end.

%% A check is {What, Expected, Got}, What being {Format, Args}.  All
%% the checks of a property are evaluated; the first mismatch fails it,
%% reported with both sides (the counterexample is shrunk from there).
holds(Checks) ->
    case [Failed || Failed = {_, Expected, Got} <- Checks, Expected =/= Got] of
        [] ->
            true;
        [{{Format, Args}, Expected, Got} | _] ->
            ?WHENFAIL(io:format(user, Format ++ ":~n  expected ~p~n  got      ~p~n",
                                Args ++ [Expected, Got]),
                      false)
    end.

%% A map built from bindings: its elements, cardinal and emptiness.
prop_build() ->
    ?FORALL({M, Model}, fmap(),
            holds([{{"elements", []}, sorted(Model), ?zm:elements(M)},
                   {{"cardinal", []}, maps:size(Model), ?zm:cardinal(M)},
                   {{"is_empty", []}, Model =:= #{}, ?zm:is_empty(M)}])).

%% Membership and lookup of a random key.
prop_mem_find() ->
    ?FORALL({{M, Model}, K}, {fmap(), key()},
            holds([{{"mem", []}, maps:is_key(K, Model), ?zm:mem(K, M)},
                   {{"find", []}, opt(K, Model), ?zm:find(K, M)}])).

%% Insertion: the whole resulting map, and the lookup of a random key.
prop_add() ->
    ?FORALL({{M, Model}, {K, V}, K1}, {fmap(), {key(), val()}, key()},
            begin
                M1 = ?zm:add(K, V, M),
                Model1 = Model#{K => V},
                holds([{{"elements", []}, sorted(Model1), ?zm:elements(M1)},
                       {{"cardinal", []}, maps:size(Model1), ?zm:cardinal(M1)},
                       {{"find", []}, opt(K1, Model1), ?zm:find(K1, M1)}])
            end).

%% Removal: the whole resulting map, and the removed key gone.
prop_remove() ->
    ?FORALL({{M, Model}, K}, {fmap(), key()},
            begin
                M1 = ?zm:remove(K, M),
                Model1 = maps:remove(K, Model),
                holds([{{"elements", []}, sorted(Model1), ?zm:elements(M1)},
                       {{"cardinal", []}, maps:size(Model1), ?zm:cardinal(M1)},
                       {{"mem, removed key", []}, false, ?zm:mem(K, M1)}])
            end).

%% [map] with a random affine function.
prop_map() ->
    ?FORALL({{M, Model}, {C, D}}, {fmap(), {val(), val()}},
            begin
                F = fun(V) -> V * C + D end,
                holds([{{"map", []}, sorted(maps:map(fun(_K, V) -> F(V) end, Model)),
                        ?zm:elements(?zm:map(F, M))}])
            end).

%% [mapi] with a random function of the key and the value.
prop_mapi() ->
    ?FORALL({{M, Model}, C}, {fmap(), val()},
            begin
                F = fun(K, V) -> K + C * V end,
                holds([{{"mapi", []}, sorted(maps:map(F, Model)), ?zm:elements(?zm:mapi(F, M))}])
            end).

%% [map2] merges two maps: its function sees the bindings of both
%% maps ([undefined] where a key is missing) and drops a key by
%% returning [undefined].  A random merge function, over the four
%% combinations of presence.
prop_map2() ->
    ?FORALL({{A, ModelA}, {B, ModelB}, Q, R},
            {fmap(), fmap(), choose(1, 7), choose(1, 5)},
            begin
                F = fun({value, X}, {value, Y}) when (X + Y) rem Q =:= 0 -> undefined;
                       ({value, X}, {value, Y}) -> {value, X - Y};
                       ({value, X}, undefined) when X rem R =:= 0 -> undefined;
                       ({value, X}, undefined) -> {value, -X};
                       (undefined, {value, Y}) -> {value, Y};
                       (undefined, undefined) -> undefined
                    end,
                Keys = lists:usort(maps:keys(ModelA) ++ maps:keys(ModelB)),
                Expected = lists:sort([ {K, V} || K <- Keys,
                                                   {value, V} <- [F(opt(K, ModelA), opt(K, ModelB))] ]),
                M = ?zm:map2(F, A, B),
                holds([{{"map2", []}, Expected, ?zm:elements(M)},
                       {{"map2, cardinal", []}, length(Expected), ?zm:cardinal(M)}])
            end).

%% [fold] visits the keys in increasing order, the accumulator last:
%% pinned with two non-commutative functions.
prop_fold() ->
    ?FORALL({{M, Model}, C, A0}, {fmap(), val(), val()},
            begin
                F = fun(K, V, Acc) -> [K + C * V | Acc] end,
                G = fun(K, V, Acc) -> Acc * 3 + K - V end,
                holds([{{"fold", []},
                        lists:foldl(fun({K, V}, Acc) -> F(K, V, Acc) end, [], sorted(Model)),
                        ?zm:fold(F, M, [])},
                       {{"fold, accumulator", []},
                        lists:foldl(fun({K, V}, Acc) -> G(K, V, Acc) end, A0, sorted(Model)),
                        ?zm:fold(G, M, A0)}])
            end).

%% [equal]: same keys, and the comparison true on every pair.  The
%% second map is a random one, or has the keys of the first with other
%% values.
prop_equal() ->
    ?FORALL({A, ModelA}, fmap(),
            ?FORALL({{B, ModelB}, Q},
                    {frequency([{1, fmap()},
                                {2, ?LET(Vals, vector(maps:size(ModelA), val()),
                                         build(lists:zip(maps:keys(ModelA), Vals)))}]),
                     choose(1, 11)},
                    begin
                        F = fun(X, Y) -> (X rem Q) =:= (Y rem Q) end,
                        SameKeys = maps:size(ModelA) =:= maps:size(ModelB)
                            andalso lists:all(fun(K) -> maps:is_key(K, ModelB) end,
                                              maps:keys(ModelA)),
                        Expected = SameKeys
                            andalso lists:all(fun(K) -> F(maps:get(K, ModelA), maps:get(K, ModelB)) end,
                                              maps:keys(ModelA)),
                        holds([{{"equal", []}, Expected, ?zm:equal(F, A, B)}])
                    end)).

%% A sequence of insertions and removals, the map being observed after
%% every step: its elements and cardinal, and [mem] and [find] on every
%% key of the range.
command() ->
    frequency([{2, {add, key(), val()}}, {1, {remove, key()}}]).

prop_sequence() ->
    ?FORALL(Cmds, resize(20, list(command())),
            sequence(Cmds, ?zm:empty(), #{})).

sequence([], _M, _Model) ->
    true;
sequence([Cmd | Rest], M, Model) ->
    {M1, Model1} = case Cmd of
                       {add, K, V} -> {?zm:add(K, V, M), Model#{K => V}};
                       {remove, K} -> {?zm:remove(K, M), maps:remove(K, Model)}
                   end,
    After = " after command ~w",
    Checks = [{{"elements" ++ After, [Cmd]}, sorted(Model1), ?zm:elements(M1)},
              {{"cardinal" ++ After, [Cmd]}, maps:size(Model1), ?zm:cardinal(M1)}]
        ++ [{{"mem ~w" ++ After, [P, Cmd]}, maps:is_key(P, Model1), ?zm:mem(P, M1)}
            || P <- ?probes]
        ++ [{{"find ~w" ++ After, [P, Cmd]}, opt(P, Model1), ?zm:find(P, M1)}
            || P <- ?probes],
    case holds(Checks) of
        true -> sequence(Rest, M1, Model1);
        Failed -> Failed
    end.

%% --------------------------------------------------------------------
%% Generators and the model
%% --------------------------------------------------------------------

%% Keys in [-20, 20], so that random maps collide; values in [-500, 500].
key() ->
    integer(-20, 20).

val() ->
    integer(-500, 500).

%% Up to 12 bindings, with duplicates (the last one wins), next to its
%% model.
fmap() ->
    ?LET(Pairs, resize(12, list({key(), val()})), build(Pairs)).

build(Pairs) ->
    { build_tree(Pairs), maps:from_list(Pairs) }.

build_tree(Pairs) ->
    lists:foldl(fun({K, V}, M) -> ?zm:add(K, V, M) end, ?zm:empty(), Pairs).

sorted(Model) ->
    lists:sort(maps:to_list(Model)).

opt(K, Model) ->
    case Model of
        #{K := V} -> {value, V};
        _ -> 'undefined'
    end.
