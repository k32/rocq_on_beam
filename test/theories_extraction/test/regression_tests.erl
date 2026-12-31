%% Differential ("oracle") testing of the extracted Erlang code,
%% module my_awesome_lib.regression, through oracle.erl.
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
    %% The todo_res_* oracles assert the crash, see oracle.erl.
    oracle:tests(?m).
