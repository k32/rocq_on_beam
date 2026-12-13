  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR locals.v
  -module('locals.m').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['bar'/1]).
  
  'foo'(_x@0) ->
    {'S', _x@0}.
  
  'bar'(_a@0) ->
    'foo'('foo'(_a@0)).
  
  
  locals.m.foo
  -module('locals.m').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['bar'/1, 'foo'/1]).
  
  'foo'(_x@0) ->
    {'S', _x@0}.
  
  'bar'(_a@0) ->
    'foo'('foo'(_a@0)).
  
  
  'refer_local'(_eta@0) ->
    (fun 'locals.m':'foo'/1)(_eta@0).
  'call_local'() ->
    'locals.m':'foo'({'S', 'O'}).








