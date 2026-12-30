A function bound by a constructor pattern of a singleton inductive (one
constructor, one field) is partially applied.  The match is extracted
as a let, so no arity is recorded for the bound variable.  Expected:
two arity-1 closures, [add2 1] and [add2 4], applied to 9.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_singleton.v

  $ unglue_erl.exe eta_singleton.gluerl
  eta_singleton

  $ cat eta_singleton.erl
  -module('eta_singleton').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['nine'/0, 'four'/0, 'one'/0, 'v'/2, 'use_box'/1, 'add2'/2]).
  
  %% (nat() -> (nat() -> nat()))
  'add2'(_a@0, _b@1) ->
    case _b@1 of
      'O' ->
        _a@0;
      {'S', _@2} ->
        {'S', 'add2'(_a@0, _@2)}
    end.
  
  %% (Box() -> prod((nat() -> nat()), (nat() -> nat())))
  'use_box'(_b@0) ->
    {'pair',
     fun(_eta@1) ->
       _b@0({'S', 'O'}, _eta@1)
     end,
     fun(_eta@2) ->
       _b@0({'S', {'S', {'S', {'S', 'O'}}}}, _eta@2)
     end}.
  
  %% Box()
  'v'(_eta@0, _eta@1) ->
    'add2'(_eta@0, _eta@1).
  
  %% nat()
  'one'() ->
    {'S', 'O'}.
  
  %% nat()
  'four'() ->
    {'S', {'S', {'S', {'S', 'O'}}}}.
  
  %% nat()
  'nine'() ->
    {'S', {'S', {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}}}.
  















  $ erlc -W tnat.erl eta_singleton.erl eta_singleton_tests.erl

  $ erl -pa . -noshell -eval "eunit:test(eta_singleton_tests), erlang:halt()."
    Test passed.
