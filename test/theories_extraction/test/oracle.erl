%% Differential ("oracle") testing of the extracted Erlang code.
%%
%% Every function F under test in a Rocq module of my_awesome_lib
%% comes with an oracle res_F/0 returning {F, Cases}, where Cases is
%% the ground truth computed by Rocq itself.  Each entry is the Rocq
%% tuple (Arg1, ..., ArgN, Expected) of a call to F; F is applied to
%% the arguments and the outcome compared with Expected: any mismatch
%% is a translation bug.
%%
%% Rocq tuples are left-nested pairs ((a1, a2), a3) and extract to
%% nested Erlang pairs, so the arity of F tells where the arguments end
%% in an entry (see entry/2).
%%
%% An oracle todo_res_F/0 is a known mistranslation: F is extracted
%% without any diagnostic but crashes at runtime.  Its test asserts the
%% crash, so that the suite stays green while the bug is, and fails
%% once the behaviour changes: the cue to rename it res_F.
-module(oracle).
-include_lib("eunit/include/eunit.hrl").
-export([tests/1]).

tests(Mod) ->
    lists:append([oracle(Mod, Res) || Res <- oracles(Mod)]).

oracles(Mod) ->
    lists:sort([Res || {Res, 0} <- Mod:module_info(exports), is_res(Res)]).

is_res(Res) ->
    case atom_to_list(Res) of
        "res_" ++ _ -> true;
        "todo_res_" ++ _ -> true;
        _ -> false
    end.

oracle(Mod, Res) ->
    {F, Cases} = Mod:Res(),
    {arity, N} = erlang:fun_info(F, arity),
    [check(Mod, Res, F, N, E) || E <- Cases].

check(Mod, Res, F, N, E) ->
    {Args, Expected} = entry(N, E),
    Name = lists:flatten(io_lib:format("~s:~s(~s)",
                                       [Mod, Res,
                                        string:join([io_lib:format("~p", [A]) || A <- Args],
                                                    ", ")])),
    case atom_to_list(Res) of
        "todo_res_" ++ _ ->
            {Name, fun() -> ?assertError({badarity, _}, apply(F, Args)) end};
        _ ->
            {Name, fun() -> ?assertEqual(Expected, apply(F, Args)) end}
    end.

entry(N, E) ->
    {args(N, element(1, E)), element(2, E)}.

args(1, T) ->
    [T];
args(N, T) ->
    args(N - 1, element(1, T)) ++ [element(2, T)].
