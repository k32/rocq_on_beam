[Set Extraction Conservative Types]: the logical field is bound in the
branch as a variable (its type is not expunged), so the number of
branch variables is larger than the number of non-dummy types.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR conservative_types.v

  $ cat conservative_types.gluerl
  -module('conservative_types').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['use'/1]).
  
  %% (K() -> nat())
  'use'(_x@0) ->
    case _x@0 of
      {'k', _dummy@1, _n@2} ->
        _n@2;
      'k0' ->
        'O'
    end.
  

