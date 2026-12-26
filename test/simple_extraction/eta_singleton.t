FIXME:
A function bound by a constructor pattern of a singleton inductive (one
constructor, one field) is partially applied.  The match is extracted
as a let, so no arity is recorded for the bound variable.  Expected:
two arity-1 closures, [add2 1] and [add2 4], applied to 9.

This requires extracting arity from the arguments:

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_singleton.v

  $ unglue_erl.exe eta_singleton.gluerl
  eta_singleton

  $ cat eta_singleton.erl
  -module('eta_singleton').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['nine'/0, 'four'/0, 'one'/0, 'v'/0, 'use_box'/1, 'add2'/2]).
  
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
    {'pair', _b@0({'S', 'O'}), _b@0({'S', {'S', {'S', {'S', 'O'}}}})}.
  
  %% Box()
  'v'() ->
    fun 'add2'/2.
  
  %% nat()
  'one'() ->
    {'S', 'O'}.
  
  %% nat()
  'four'() ->
    {'S', {'S', {'S', {'S', 'O'}}}}.
  
  %% nat()
  'nine'() ->
    {'S', {'S', {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}}}.
  








  $ erlc -W tnat.erl eta_singleton.erl

  $ erl -noshell -eval 'R = try {pair, F1, F2} = eta_singleton:use_box(eta_singleton:v()), {F1(eta_singleton:nine()), F2(eta_singleton:nine())} catch error:{badarity, _} -> {error, badarity}; C:E -> {C, E} end, io:format("~p~n", [tnat:conv(R)]), halt().'
  {error,badarity}
