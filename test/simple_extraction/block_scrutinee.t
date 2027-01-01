A single-branch case and a let as a scrutinee ([case <expr> of]):
same as block_arg.t.  Expected: [(3 - 1) + 10] and [((3 + 3 + 3) - 1) + 10].

  $ . ./env.sh

  $ rocq compile -I $TESTDIR block_scrutinee.v

  $ cat block_scrutinee.gluerl
  -module('block_scrutinee').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['three'/0, 'v'/0, 'scrut_let'/1, 'scrut_case'/1, 'add2'/2]).
  
  %% (nat() -> (nat() -> nat()))
  'add2'(_a@0, _b@1) ->
    case _b@1 of
      'O' ->
        _a@0;
      {'S', _@2} ->
        {'S', 'add2'(_a@0, _@2)}
    end.
  
  %% (P2() -> nat())
  'scrut_case'(_r@0) ->
    case begin
           {'mkP2', _g@2, _dummy@3} = _r@0,
           _g@2
         end of
      'O' ->
        'O';
      {'S', _n@1} ->
        'add2'(_n@1,
               {'S',
                {'S',
                 {'S', {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}}}})
    end.
  
  %% (nat() -> nat())
  'scrut_let'(_a@0) ->
    case begin
           _z@2 = 'add2'(_a@0, _a@0),
           'add2'(_z@2, _a@0)
         end of
      'O' ->
        'O';
      {'S', _n@1} ->
        'add2'(_n@1,
               {'S',
                {'S',
                 {'S', {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}}}})
    end.
  
  %% P2()
  'v'() ->
    {'mkP2',
     {'S', {'S', {'S', 'O'}}},
     {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}}.
  
  %% nat()
  'three'() ->
    {'S', {'S', {'S', 'O'}}}.
  

  $ unglue_erl.exe block_scrutinee.gluerl
  block_scrutinee

Compile:

  $ erlc -W tnat.erl block_scrutinee.erl block_scrutinee_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(block_scrutinee_tests), erlang:halt()."
    2 tests passed.
