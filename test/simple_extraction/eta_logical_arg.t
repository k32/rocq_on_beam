A top-level function with a leading logical argument is stored in a
constructor field whose type still has it.  Rocq's extraction expunges
the logical argument from the definition ([fL] has arity 1) and wraps
the constant back as [fun _ -> fL] when it is stored in the field.  The
wrapper is translated as a function taking the dummy argument and the
arguments of [fL], so the call through the field passes both.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_logical_arg.v

  $ unglue_erl.exe eta_logical_arg.gluerl
  eta_logical_arg

  $ cat eta_logical_arg.erl
  -module('eta_logical_arg').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['v'/0, 'use'/1, 'fL'/1]).
  
  %% (nat() -> nat())
  'fL'(_x@0) ->
    _x@0.
  
  %% (T() -> nat())
  'use'(_i@0) ->
    case _i@0 of
      {'c', _g@1} ->
        _g@1('~ROCQ_PROP', {'S', 'O'});
      'c0' ->
        'O'
    end.
  
  %% T()
  'v'() ->
    {'c', fun(_@0, _@1) ->
            'fL'(_@1)
          end}.
  

  $ erlc -W tnat.erl eta_logical_arg.erl

  $ erl -noshell -eval 'R = try tnat:conv(eta_logical_arg:use(eta_logical_arg:v())) catch C:E -> {C,E} end, io:format("~p~n", [R]), halt().'
  1
