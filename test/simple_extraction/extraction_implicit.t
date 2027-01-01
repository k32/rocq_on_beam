[Extraction Implicit d [1]]: the implicit argument is killed in the
branch signature ([Kill (Kimplicit _)]) while its type is not a
[Tdummy], so the variable-type check sees one more type than variables.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR extraction_implicit.v

  $ cat extraction_implicit.gluerl
  -module('extraction_implicit').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['use'/1, 'null1'/1]).
  
  %% (nat() -> nat())
  'null1'(_dummy@0) ->
    'O'.
  
  %% (J() -> prod((nat() -> nat()), (nat() -> nat())))
  'use'(_j@0) ->
    case _j@0 of
      {'d', _g@1} ->
        {'pair', _g@1, _g@1};
      'e' ->
        {'pair', fun 'null1'/1, fun 'null1'/1}
    end.
  
