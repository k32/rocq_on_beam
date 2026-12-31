-module('Stdlib.ZArith.Int.Z_as_Int').
-compile([no_auto_import, nowarn_unused_function]).
-export(['i2z'/1,
         'ge_lt_dec'/2,
         'gt_le_dec'/2,
         'eq_dec'/2,
         'leb'/2,
         'ltb'/2,
         'eqb'/2,
         'max'/2,
         'mul'/2,
         'sub'/2,
         'opp'/1,
         'add'/2,
         '_3'/0,
         '_2'/0,
         '_1'/0,
         '_0'/0
         ]).

%% Z()
'_0'() ->
  0.

%% Z()
'_1'() ->
  1.

%% Z()
'_2'() ->
  2.

%% Z()
'_3'() ->
  3.

%% (Z() -> (Z() -> Z()))
'add'(_eta@0, _eta@1) ->
  'erlang':'+'(_eta@0, _eta@1).

%% (Z() -> Z())
'opp'(_eta@0) ->
  'erlang':'-'(_eta@0).

%% (Z() -> (Z() -> Z()))
'sub'(_eta@0, _eta@1) ->
  'erlang':'-'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'mul'(_eta@0, _eta@1) ->
  'erlang':'*'(_eta@0, _eta@1).

%% (Z() -> (Z() -> Z()))
'max'(_eta@0, _eta@1) ->
  'erlang':'max'(_eta@0, _eta@1).

%% (Z() -> (Z() -> bool()))
'eqb'(_eta@0, _eta@1) ->
  'erlang':'=:='(_eta@0, _eta@1).

%% (Z() -> (Z() -> bool()))
'ltb'(_eta@0, _eta@1) ->
  'erlang':'<'(_eta@0, _eta@1).

%% (Z() -> (Z() -> bool()))
'leb'(_eta@0, _eta@1) ->
  'erlang':'=<'(_eta@0, _eta@1).

%% (Z() -> (Z() -> sumbool()))
'eq_dec'(_eta@0, _eta@1) ->
  'erlang':'=:='(_eta@0, _eta@1).

%% (Z() -> (Z() -> sumbool()))
'gt_le_dec'(_i@0, _j@1) ->
  _b@2 = 'erlang':'<'(_j@1, _i@0),
  case _b@2 of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

%% (Z() -> (Z() -> sumbool()))
'ge_lt_dec'(_i@0, _j@1) ->
  _b@2 = 'erlang':'<'(_i@0, _j@1),
  case _b@2 of
    'true' ->
      'false';
    'false' ->
      'true'
  end.

%% (t() -> Z())
'i2z'(_n@0) ->
  _n@0.

