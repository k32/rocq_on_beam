A local fixpoint with a function-typed parameter partially applied in
its body: the parameter takes the arity of the argument the fixpoint is
applied to, and [g I] is eta-expanded.  Expected: [8].

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_local_fix.v

  $ unglue_erl.exe eta_local_fix.gluerl
  eta_local_fix

  $ cat eta_local_fix.erl
  -module('eta_local_fix').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['r3'/0, 'local_fix_param'/2]).
  
  %% (nat() -> (nat() -> nat()))
  'local_fix_param'(_n@0, _eta@1) ->
    ((fun _fix@2(_g@3, _m@4) ->
        case _m@4 of
          'O' ->
            fun(_eta@5) ->
              _g@3('~ROCQ_PROP', _eta@5)
            end;
          {'S', _@6} ->
            _fix@2(_g@3, _@6)
        end
      end)(fun(_@7, _x@8) ->
             {'S', _x@8}
           end, _n@0))(_eta@1).
  
  %% nat()
  'r3'() ->
    'local_fix_param'({'S', {'S', 'O'}},
                      {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}).
  

Compile:

  $ erlc -W tnat.erl eta_local_fix.erl eta_local_fix_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(eta_local_fix_tests), erlang:halt()."
    Test passed.
