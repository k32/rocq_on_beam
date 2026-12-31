%% Typeclasses and instances in the extracted code
%% (my_awesome_lib.typeclasses): dictionary passing.
%%
%% The oracle tests come from oracle.erl.  The other tests look at the
%% dictionaries themselves: a class with one field is its method, so an
%% instance is a function and an instance with parameters takes the
%% other instances as arguments; a class with two fields is a record.
%% A function-typed instance is a curried chain like any other, hence
%% flattened: it takes its arguments together and cannot be partially
%% applied, so the dictionary of a compound instance is a closure
%% built by hand, as the extracted code builds it at each call.
-module(typeclasses_tests).
-include_lib("eunit/include/eunit.hrl").

-define(m, 'my_awesome_lib.typeclasses').

oracle_test_() ->
    oracle:tests(?m).

%% The projections: the method applied to the dictionary.
projection_test() ->
    ?assertEqual(7, ?m:size(fun ?m:nat_size/1, 7)),
    ?assertEqual([1, 5], ?m:append(fun ?m:list_sg/2, [1], [5])),
    ?assertEqual(5, ?m:convert(fun ?m:n2z/1, 5)),
    ?assertEqual(5, ?m:convert(fun ?m:z2n/1, 5)).

%% An instance with parameters is a function of the other instances,
%% flattened with the method's argument: [list_size] takes the
%% instance of [A] and the list, [prod_size] two instances and the
%% pair.  A dictionary for a nested instance is a closure.
dictionary_test() ->
    ?assertEqual(1, arity(fun ?m:nat_size/1)),
    ?assertEqual(2, arity(fun ?m:list_size/2)),
    ?assertEqual(3, arity(fun ?m:prod_size/3)),
    ?assertEqual(2, arity(fun ?m:tc_size_poly/2)),
    ?assertEqual(6, ?m:list_size(fun ?m:nat_size/1, [1, 2, 3])),
    ?assertEqual(1, ?m:list_size(fun ?m:bool_size/1, [true])),
    ?assertEqual(12, ?m:prod_size(fun ?m:nat_size/1, fun ?m:nat_size/1, {3, 4})),
    %% The dictionary of a compound type is a closure, built by hand
    %% as the extracted code builds it (tc_size_poly_prod).
    NatSize = fun ?m:nat_size/1,
    PairSize = fun(P) -> ?m:prod_size(NatSize, NatSize, P) end,
    ListNatSize = fun(L) -> ?m:list_size(NatSize, L) end,
    ?assertEqual(2, ?m:size(PairSize, {1, 2})),
    ?assertEqual(6, ?m:size(ListNatSize, [1, 2, 3])),
    %% The same polymorphic function, three dictionaries of the
    %% element type.
    ?assertEqual(9, ?m:tc_size_poly(NatSize, [1, 2, 3])),
    ?assertEqual(3, ?m:tc_size_poly(fun ?m:bool_size/1, [true, false])),
    ?assertEqual(16, ?m:tc_size_poly(PairSize, [{1, 2}, {3, 4}])).

%% A class with two fields: the instance is a record, the methods
%% projections.
record_test() ->
    Inst = ?m:nat_counted(),
    ?assertMatch({'Build_Counted', _, 100}, Inst),
    Count = element(2, Inst),
    ?assertEqual(1, arity(Count)),
    ?assertEqual(7, Count(7)),
    ?assertEqual(7, ?m:count(Inst, 7)),
    ?assertEqual(100, ?m:total(Inst)).

%% A partially applied method: the chain is flattened, the function
%% takes the key and the remaining argument together (the values are
%% in the oracle res_tc_append_partial).
partial_application_test() ->
    ?assertEqual(2, arity(fun ?m:tc_append_partial/2)).

arity(F) ->
    {arity, N} = erlang:fun_info(F, arity),
    N.
