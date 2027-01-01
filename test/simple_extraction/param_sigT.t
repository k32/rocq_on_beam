A [sigT] whose first parameter is [Set] (a type paired with a value):
the first field is bound in the branch, but has a dummy ML type.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR param_sigT.v

  $ cat param_sigT.gluerl
  -module('param_sigT').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['v'/0, 'untag'/1]).
  
  %% (dyn(_1) -> _1)
  'untag'(_x@0) ->
    {'existT', _dummy@1, _r@2} = _x@0,
    _r@2.
  
  %% dyn(nat())
  'v'() ->
    {'existT', '~ROCQ_TYPE', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}.
  
