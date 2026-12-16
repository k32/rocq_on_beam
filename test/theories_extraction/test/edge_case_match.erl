%% Helper for the custom match protocol test in my_awesome_lib.edge_cases:
%% the inductive [two] is custom-extracted with the match function
%% "edge_case_match:two_match".  The generated code calls
%% edge_case_match:two_match(BranchMkTwo, BranchTwoUnit, Scrutinee) where
%% each branch closure receives the constructor fields (the mkTwo
%% branch takes two arguments, the twoUnit branch none).
-module(edge_case_match).
-export([two_match/3]).

two_match(MkTwo, TwoUnit, T) ->
    case T of
        {mkTwo, A, B} -> MkTwo(A, B);
        twoUnit       -> TwoUnit()
    end.
