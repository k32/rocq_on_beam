-module('my_awesome_lib.fmap.ZM.Raw.Proofs.L.PX.MO').
-compile([no_auto_import, nowarn_unused_function]).
-export(['eqb'/2, 'lt_dec'/2, 'eq_dec'/2]).

%% (Z() -> (Z() -> sumbool()))
'eq_dec'(_eta@0, _eta@1) ->
  'my_awesome_lib.fmap.Z_OT':'eq_dec'(_eta@0, _eta@1).

%% (Z() -> (Z() -> sumbool()))
'lt_dec'(_x@0, _y@1) ->
  case 'my_awesome_lib.fmap.Z_OT':'compare'(_x@0, _y@1) of
    'LT' ->
      'true';
    _ ->
      'false'
  end.

%% (Z() -> (Z() -> bool()))
'eqb'(_x@0, _y@1) ->
  case 'eq_dec'(_x@0, _y@1) of
    'true' ->
      'true';
    'false' ->
      'false'
  end.

