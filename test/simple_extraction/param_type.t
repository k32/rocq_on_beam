Type parameter instantiated with [Type]: the head variable is bound by
the branch but its substituted ML type is [Tdummy].

  $ . ./env.sh

  $ rocq compile -I $TESTDIR param_type.v

  $ cat param_type.gluerl
  -module('param_type').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['tl_type'/1]).
  
  %% (list(`Tdummy) -> list(`Tdummy))
  'tl_type'(_l@0) ->
    case _l@0 of
      'nil' ->
        'nil';
      {'cons', _dummy@1, _rest@2} ->
        _rest@2
    end.
  
