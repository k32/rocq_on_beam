%% Differential ("oracle") testing of the extracted Erlang code.
%%
%% Every function F under test in the Rocq module
%% my_awesome_lib.edge_cases comes with an oracle res_F/0 returning
%% {F, Cases}, where Cases/0 is the table of entries, computed by Rocq
%% itself (the ground truth).  Each entry is the Rocq tuple
%% (Arg1, ..., ArgN, Expected) of a call to F.  Here F is applied to
%% the arguments and the outcome is compared with Expected: any
%% mismatch is a translation bug.
%%
%% Rocq tuples are left-nested pairs ((a1, a2), a3) and extract to
%% nested Erlang pairs, so the arity of F tells where the arguments end
%% in an entry (see entry/2).
-module(edge_cases_tests).
-include_lib("eunit/include/eunit.hrl").

-define(m, 'my_awesome_lib.edge_cases').

%% One eunit test per entry of every oracle; the oracles are found by
%% their name.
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
    [check(Res, F, N, E) || E <- Cases()].

check(Res, F, N, E) ->
    {Args, Expected} = entry(N, E),
    Name = lists:flatten(io_lib:format("~s(~s)",
                                       [Res,
                                        string:join([io_lib:format("~p", [A]) || A <- Args],
                                                    ", ")])),
    {Name, fun() -> ?assertEqual(Expected, apply(F, Args)) end}.


%% A Rocq tuple (a1, ..., aN, expected) is left-nested
%% ((a1, ..., aN), expected) and extracts to nested Erlang pairs, so
%% the arguments live inside element(1, E) and the expected value is
%% always element(2, E).

entry(N, E) ->
    {args(N, element(1, E)), element(2, E)}.

args(1, T) ->
    [T];
args(N, T) ->
    args(N - 1, element(1, T)) ++ [element(2, T)].
