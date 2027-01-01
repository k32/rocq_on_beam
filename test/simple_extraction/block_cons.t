A single-branch case as the head of a list cell ([hd | tl]): the
comma of the statement sequence must not end the cell.  Expected: [3]
followed by the argument list.

  $ . ./env.sh

  $ rocq compile -I $TESTDIR block_cons.v

  $ cat block_cons.gluerl
  -module('block_cons').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['v'/0, 'cons_case'/2]).
  
  %% (P2() -> (list(nat()) -> list(nat())))
  'cons_case'(_r@0, _l@1) ->
    [begin
       {'mkP2', _g@2, _dummy@3} = _r@0,
       _g@2
     end | _l@1].
  
  %% P2()
  'v'() ->
    {'mkP2',
     {'S', {'S', {'S', 'O'}}},
     {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}}.
  

  $ unglue_erl.exe block_cons.gluerl
  block_cons

Compile:

  $ erlc -W tnat.erl block_cons.erl block_cons_tests.erl

Test:

  $ erl -pa . -noshell -eval "eunit:test(block_cons_tests), erlang:halt()."
    Test passed.
