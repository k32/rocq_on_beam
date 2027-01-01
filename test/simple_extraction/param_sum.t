A [Set]-valued constructor argument ([Set + nat]): the branch of [inl]
binds one variable, whose type is [Tdummy] after substitution.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR param_sum.v

  $ cat param_sum.gluerl
  -module('param_sum').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['pick'/1]).
  
  %% (sum(`Tdummy, nat()) -> nat())
  'pick'(_s@0) ->
    case _s@0 of
      {'inl', _dummy@1} ->
        'O';
      {'inr', _n@2} ->
        _n@2
    end.
  
