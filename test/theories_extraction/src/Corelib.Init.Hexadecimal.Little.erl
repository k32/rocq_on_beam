-module('Corelib.Init.Hexadecimal.Little').
-compile([no_auto_import, nowarn_unused_function]).
-export(['succ_double'/1, 'double'/1, 'succ'/1]).

%% (uint() -> uint())
'succ'(_d@0) ->
  case _d@0 of
    'Nil' ->
      {'D1', 'Nil'};
    {'D0', _d@1} ->
      {'D1', _d@1};
    {'D1', _d@2} ->
      {'D2', _d@2};
    {'D2', _d@3} ->
      {'D3', _d@3};
    {'D3', _d@4} ->
      {'D4', _d@4};
    {'D4', _d@5} ->
      {'D5', _d@5};
    {'D5', _d@6} ->
      {'D6', _d@6};
    {'D6', _d@7} ->
      {'D7', _d@7};
    {'D7', _d@8} ->
      {'D8', _d@8};
    {'D8', _d@9} ->
      {'D9', _d@9};
    {'D9', _d@10} ->
      {'Da', _d@10};
    {'Da', _d@11} ->
      {'Db', _d@11};
    {'Db', _d@12} ->
      {'Dc', _d@12};
    {'Dc', _d@13} ->
      {'Dd', _d@13};
    {'Dd', _d@14} ->
      {'De', _d@14};
    {'De', _d@15} ->
      {'Df', _d@15};
    {'Df', _d@16} ->
      {'D0', 'succ'(_d@16)}
  end.

%% (uint() -> uint())
'double'(_d@0) ->
  case _d@0 of
    'Nil' ->
      'Nil';
    {'D0', _d@1} ->
      {'D0', 'double'(_d@1)};
    {'D1', _d@2} ->
      {'D2', 'double'(_d@2)};
    {'D2', _d@3} ->
      {'D4', 'double'(_d@3)};
    {'D3', _d@4} ->
      {'D6', 'double'(_d@4)};
    {'D4', _d@5} ->
      {'D8', 'double'(_d@5)};
    {'D5', _d@6} ->
      {'Da', 'double'(_d@6)};
    {'D6', _d@7} ->
      {'Dc', 'double'(_d@7)};
    {'D7', _d@8} ->
      {'De', 'double'(_d@8)};
    {'D8', _d@9} ->
      {'D0', 'succ_double'(_d@9)};
    {'D9', _d@10} ->
      {'D2', 'succ_double'(_d@10)};
    {'Da', _d@11} ->
      {'D4', 'succ_double'(_d@11)};
    {'Db', _d@12} ->
      {'D6', 'succ_double'(_d@12)};
    {'Dc', _d@13} ->
      {'D8', 'succ_double'(_d@13)};
    {'Dd', _d@14} ->
      {'Da', 'succ_double'(_d@14)};
    {'De', _d@15} ->
      {'Dc', 'succ_double'(_d@15)};
    {'Df', _d@16} ->
      {'De', 'succ_double'(_d@16)}
  end.

%% (uint() -> uint())
'succ_double'(_d@0) ->
  case _d@0 of
    'Nil' ->
      {'D1', 'Nil'};
    {'D0', _d@1} ->
      {'D1', 'double'(_d@1)};
    {'D1', _d@2} ->
      {'D3', 'double'(_d@2)};
    {'D2', _d@3} ->
      {'D5', 'double'(_d@3)};
    {'D3', _d@4} ->
      {'D7', 'double'(_d@4)};
    {'D4', _d@5} ->
      {'D9', 'double'(_d@5)};
    {'D5', _d@6} ->
      {'Db', 'double'(_d@6)};
    {'D6', _d@7} ->
      {'Dd', 'double'(_d@7)};
    {'D7', _d@8} ->
      {'Df', 'double'(_d@8)};
    {'D8', _d@9} ->
      {'D1', 'succ_double'(_d@9)};
    {'D9', _d@10} ->
      {'D3', 'succ_double'(_d@10)};
    {'Da', _d@11} ->
      {'D5', 'succ_double'(_d@11)};
    {'Db', _d@12} ->
      {'D7', 'succ_double'(_d@12)};
    {'Dc', _d@13} ->
      {'D9', 'succ_double'(_d@13)};
    {'Dd', _d@14} ->
      {'Db', 'succ_double'(_d@14)};
    {'De', _d@15} ->
      {'Dd', 'succ_double'(_d@15)};
    {'Df', _d@16} ->
      {'Df', 'succ_double'(_d@16)}
  end.

