-module('my_awesome_lib.fmap.Z_OT').
-compile([no_auto_import, nowarn_unused_function]).
-export(['eq_dec'/2, 'compare'/2]).

%% (t() -> (t() -> Compare(Z())))
'compare'(_x@0, _y@1) ->
  _c@2 = 'rocq_shim':'z_compare'(_x@0, _y@1),
  case _c@2 of
    'Eq' ->
      'EQ';
    'Lt' ->
      'LT';
    'Gt' ->
      'GT'
  end.

%% (t() -> (t() -> sumbool()))
'eq_dec'(_eta@0, _eta@1) ->
  'erlang':'=:='(_eta@0, _eta@1).

