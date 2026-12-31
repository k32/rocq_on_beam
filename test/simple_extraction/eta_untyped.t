The parameter of a callback has no type in the MiniML.  It is applied
as Rocq wrote the application, to all of its arguments, which is only
sound if the application is saturated.  A partial application has no
Erlang arity; the visible cases are rejected.

  $ . ./env.sh

Saturated applications of the callback parameter: compiled as calls
with all the arguments.  Expected: [10].

  $ rocq compile -I $TESTDIR eta_untyped_ok.v

  $ unglue_erl.exe eta_untyped_ok.gluerl
  eta_untyped_ok

  $ cat eta_untyped_ok.erl
  -module('eta_untyped_ok').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['r'/0, 'apply2'/1, 'myadd'/2]).
  
  %% (nat() -> (nat() -> nat()))
  'myadd'(_a@0, _b@1) ->
    case _b@1 of
      'O' ->
        _a@0;
      {'S', _@2} ->
        {'S', 'myadd'(_a@0, _@2)}
    end.
  
  %% ((((nat() -> (nat() -> nat())) -> nat()) -> nat()) -> nat())
  'apply2'(_k@0) ->
    _k@0(fun(_g@1) ->
           'myadd'(_g@1({'S', 'O'}, {'S', {'S', 'O'}}),
                   _g@1({'S', {'S', {'S', 'O'}}},
                        {'S', {'S', {'S', {'S', 'O'}}}}))
         end).
  
  %% nat()
  'r'() ->
    'apply2'(fun(_k@0) ->
               _k@0(fun 'myadd'/2)
             end).
  

Compile:

  $ erlc -W tnat.erl eta_untyped_ok.erl eta_untyped_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(eta_untyped_tests), erlang:halt()."
    Test passed.

Applied to a different number of arguments elsewhere:

  $ rocq compile -I $TESTDIR eta_untyped_count.v
  File "./eta_untyped_count.v", line 11, characters 0-26:
  Error:
  In eta_untyped_count.count: _g@2 is applied to 2 argument(s) here, and to 1 elsewhere.  A function without type information can only be applied to all its arguments: a partial application of 
  _g@2 has no Erlang arity
  
  [1]

The result is bound by a let and applied again:

  $ rocq compile -I $TESTDIR eta_untyped_let.v
  File "./eta_untyped_let.v", line 11, characters 0-25:
  Error:
  In eta_untyped_let.part: _h@2 is the result of applying a function without type information, and is applied again.  A function without type information can only be applied to all its arguments: a partial application of 
  _h@2 has no Erlang arity
  
  [1]

The result is stored in a field of a function type:

  $ rocq compile -I $TESTDIR eta_untyped_field.v
  File "./eta_untyped_field.v", line 13, characters 0-26:
  Error:
  In eta_untyped_field.field: The result of applying 
  _g@2, a function without type information, is stored in a field of a function type: the application is partial.  A partial application of such a function has no Erlang arity
  
  [1]
