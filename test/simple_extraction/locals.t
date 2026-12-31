  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR locals.v
  -module('locals.m').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['bar'/1]).
  
  %% (nat() -> nat())
  'foo'(_x@0) ->
    {'S', _x@0}.
  
  %% (nat() -> nat())
  'bar'(_a@0) ->
    'foo'('foo'(_a@0)).
  
  
  locals.m.foo
  -module('locals.m').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['bar'/1, 'foo'/1]).
  
  %% (nat() -> nat())
  'foo'(_x@0) ->
    {'S', _x@0}.
  
  %% (nat() -> nat())
  'bar'(_a@0) ->
    'foo'('foo'(_a@0)).
  
  
  %% (nat() -> nat())
  'refer_local'(_eta@0) ->
    'locals.m':'foo'(_eta@0).
  %% nat()
  'call_local'() ->
    'locals.m':'foo'({'S', 'O'}).








