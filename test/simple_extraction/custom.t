  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR custom.v
       = false
       : bool
       = true
       : bool

  $ cat custom.gluerl
  -module('custom').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['t_bool_ops'/2,
           'mylen'/1,
           'constr_list'/1,
           'match_pair'/1,
           'constr_pair'/1,
           't_call_custom_eta'/2,
           't_call_custom'/1
           ]).
  
  %% (nat() -> nat())
  't_call_custom'(_a@0) ->
    'erlang':'+'(_a@0, _a@0).
  
  %% (nat() -> (nat() -> nat()))
  't_call_custom_eta'(_a@0, _eta@1) ->
    'erlang':'+'('erlang':'+'(_a@0, {'S', 'O'}), _eta@1).
  
  %% (_1 -> prod(_1, _1))
  'constr_pair'(_a@0) ->
    {_a@0, _a@0}.
  
  %% (prod(_1, _1) -> _1)
  'match_pair'(_p@0) ->
    {_a@1, _@2} = _p@0,
    _a@1.
  
  %% (_1 -> list(_1))
  'constr_list'(_a@0) ->
    [_a@0 | [_a@0 | [_a@0 | []]]].
  
  %% (list(_1) -> nat())
  'mylen'(_l@0) ->
    (fun _fix@1(_len@2, _l@3) ->
       case _l@3 of
         [] ->
           _len@2;
         [_@4 | _l@5] ->
           _fix@1({'S', _len@2}, _l@5)
       end
     end)('O', _l@0).
  
  %% (bool() -> (bool() -> bool()))
  't_bool_ops'(_a@0, _b@1) ->
    (('erlang':'not'(_a@0)) andalso ((_a@0) orelse ('erlang':'xor'(_b@1, _a@0))))
      andalso
      ('erlang':'xor'(_a@0, _b@1)).
  



































  $ unglue_erl.exe custom.gluerl
  custom

Compile and run:

  $ erlc custom.erl

  $ erl -pa . -noshell -eval 'io:format("~p~n", [custom:t_call_custom(1)]), halt().'
  2

  $ erl -pa . -noshell -eval 'io:format("~p~n", [custom:constr_pair(1)]), halt().'
  {1,1}

  $ erl -pa . -noshell -eval 'io:format("~p~n", [custom:match_pair({1, 2})]), halt().'
  1

  $ erl -pa . -noshell -eval 'io:format("~p~n", [custom:constr_list(1)]), halt().'
  [1,1,1]

  $ erl -pa . -noshell -eval 'io:format("~p~n", [custom:mylen([1, 2, 3, 4])]), halt().'
  {'S',{'S',{'S',{'S','O'}}}}

  $ erl -pa . -noshell -eval 'io:format("~p~n", [custom:t_bool_ops(true, true)]), halt().'
  false

  $ erl -pa . -noshell -eval 'io:format("~p~n", [custom:t_bool_ops(false, true)]), halt().'
  true
