A user-defined container instantiated with a logical type
([boxed Prop]): the field is bound in the branch, but has a dummy ML
type.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR param_boxed.v

  $ cat param_boxed.gluerl
  -module('param_boxed').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['v'/0, 'size'/1]).
  
  %% (boxed(`Tdummy) -> nat())
  'size'(_b@0) ->
    case _b@0 of
      {'mk_box', _dummy@1} ->
        'O';
      'no_box' ->
        {'S', 'O'}
    end.
  
  %% boxed(`Tdummy)
  'v'() ->
    {'mk_box', '~ROCQ_TYPE'}.
  
