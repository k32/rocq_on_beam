-module('Corelib.Init.Decimal.Little').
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
      {'D0', 'succ'(_d@10)}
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
      {'D0', 'succ_double'(_d@6)};
    {'D6', _d@7} ->
      {'D2', 'succ_double'(_d@7)};
    {'D7', _d@8} ->
      {'D4', 'succ_double'(_d@8)};
    {'D8', _d@9} ->
      {'D6', 'succ_double'(_d@9)};
    {'D9', _d@10} ->
      {'D8', 'succ_double'(_d@10)}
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
      {'D1', 'succ_double'(_d@6)};
    {'D6', _d@7} ->
      {'D3', 'succ_double'(_d@7)};
    {'D7', _d@8} ->
      {'D5', 'succ_double'(_d@8)};
    {'D8', _d@9} ->
      {'D7', 'succ_double'(_d@9)};
    {'D9', _d@10} ->
      {'D9', 'succ_double'(_d@10)}
  end.

