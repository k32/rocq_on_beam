%% Differential ("oracle") testing of the extracted Erlang code, same
%% principle as edge_cases_tests: every oracle res_F/0 of the Rocq
%% module my_awesome_lib.regression returns {F, Cases}, where Cases is
%% the ground truth computed by Rocq itself, and F applied to the
%% arguments of an entry must give its expected value.
%%
%% The oracles todo_res_F/0 are known mistranslations: F is extracted
%% without any diagnostic but crashes at runtime (a partial
%% application of a callback parameter is translated as a saturated
%% call).  Their tests assert the crash, so that the suite stays green
%% while the bug is; they fail once the translation changes, which is
%% the cue to rename the oracle to res_F.
-module(regression_tests).
-include_lib("eunit/include/eunit.hrl").

-define(m, 'my_awesome_lib.regression').

oracle_test_() ->
    lists:append([oracle(Res) || Res <- oracles()]).

oracles() ->
    lists:sort([Res || {Res, 0} <- ?m:module_info(exports), is_res(Res)]).

is_res(Res) ->
    case atom_to_list(Res) of
        "res_" ++ _ -> true;
        "todo_res_" ++ _ -> true;
        _ -> false
    end.

oracle(Res) ->
    {F, Cases} = ?m:Res(),
    {arity, N} = erlang:fun_info(F, arity),
    [check(Res, F, N, E) || E <- Cases].

check(Res, F, N, E) ->
    {Args, Expected} = entry(N, E),
    Name = lists:flatten(io_lib:format("~s(~s)",
                                       [Res,
                                        string:join([io_lib:format("~p", [A]) || A <- Args],
                                                    ", ")])),
    case atom_to_list(Res) of
        "todo_res_" ++ _ ->
            %% TODO: expected ~p, currently a crash.
            {Name, fun() -> ?assertError({badarity, _}, apply(F, Args)) end};
        _ ->
            {Name, fun() -> ?assertEqual(Expected, apply(F, Args)) end}
    end.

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
