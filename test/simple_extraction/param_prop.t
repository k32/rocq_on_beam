Type parameter of an inductive instantiated with a logical type: the
variable-type check must count the variables the extraction actually
binds, not the non-dummy substituted types.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR param_prop.v

  $ cat param_prop.gluerl
  -module('param_prop').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['tl_prop'/1]).
  
  %% (list(`Tdummy) -> list(`Tdummy))
  'tl_prop'(_l@0) ->
    case _l@0 of
      'nil' ->
        'nil';
      {'cons', _dummy@1, _rest@2} ->
        _rest@2
    end.
  
