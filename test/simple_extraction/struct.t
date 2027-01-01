  $ . ./env.sh

  $ rocq compile -I $TESTDIR struct.v
  -module('struct.m').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['foo'/1]).
  
  %% (_1 -> prod(_1, _1))
  'foo'(_a@0) ->
    {'pair', _a@0, _a@0}.
  
  -module('struct').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['bar'/1, 'hi'/0]).
  
  %% nat()
  'hi'() ->
    {'S', 'O'}.
  
  %% (nat() -> nat())
  'bar'(_a@0) ->
    {'pair', _dummy@1, _x@2} = 'struct.m':'foo'(_a@0),
    'Corelib.Init.Nat':'add'(_x@2, _x@2).
  
  -module('Corelib.Init.Nat').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['add'/2]).
  
  %% (nat() -> (nat() -> nat()))
  'add'(_n@0, _m@1) ->
    case _n@0 of
      'O' ->
        _m@1;
      {'S', _p@2} ->
        {'S', 'add'(_p@2, _m@1)}
    end.
  
  






