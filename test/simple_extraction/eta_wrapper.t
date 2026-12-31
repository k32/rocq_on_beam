Rocq's extraction of a strict curried language expunges the logical
arguments of a definition and wraps the function back as [fun _ -> f]
where a type that still has the logical arrow is expected.  The wrapper
is translated as a function taking the dummy argument and the
arguments of [f], so the dummy stays a real argument on both sides.
Expected: [use v = 1], [uselet = 2], [uselam = 2], [useeta = 1],
[w1 = 1], [w2 5 = 5], [w3 = 1], [ho = 2], [bar = 1], [baz = 1],
[baz2 = 2], [useu = 1], [uselamu = 3], [use2 = 3], [use3 = 14].

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_wrapper.v

  $ unglue_erl.exe eta_wrapper.gluerl
  eta_wrapper

  $ cat eta_wrapper.erl
  -module('eta_wrapper').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['use3'/1,
           'v3'/0,
           'g3'/3,
           'use2'/1,
           'v2'/0,
           'h'/2,
           'uselamu'/0,
           'lamu'/1,
           'useu'/0,
           'vu'/1,
           'baz2'/0,
           'apply_foo2'/1,
           'baz'/0,
           'apply_foo'/1,
           'bar'/0,
           'foo2'/1,
           'foo'/1,
           'ho'/0,
           'w3'/0,
           'w2'/1,
           'w1'/0,
           'use'/1,
           'etaL'/0,
           'lamL'/0,
           'letL'/0,
           'v'/0,
           'fL'/1
           ]).
  
  %% (nat() -> nat())
  'fL'(_x@0) ->
    _x@0.
  
  %% T()
  'v'() ->
    {'c', fun(_@0, _@1) ->
            'fL'(_@1)
          end}.
  
  %% T()
  'letL'() ->
    _g@0 = fun(_x@1) ->
             {'S', _x@1}
           end,
    {'c', fun(_@2, _@3) ->
            _g@0(_@3)
          end}.
  
  %% T()
  'lamL'() ->
    {'c', fun(_@0, _x@1) ->
            {'S', _x@1}
          end}.
  
  %% T()
  'etaL'() ->
    {'c', fun(_@0, _@1) ->
            'fL'(_@1)
          end}.
  
  %% (T() -> nat())
  'use'(_i@0) ->
    case _i@0 of
      {'c', _g@1} ->
        _g@1('~ROCQ_PROP', {'S', 'O'});
      'c0' ->
        'O'
    end.
  
  %% nat()
  'w1'() ->
    'fL'({'S', 'O'}).
  
  %% (nat() -> nat())
  'w2'(_eta@0) ->
    'fL'(_eta@0).
  
  %% nat()
  'w3'() ->
    'fL'({'S', 'O'}).
  
  %% nat()
  'ho'() ->
    'fL'({'S', {'S', 'O'}}).
  
  %% (`Tdummy -> nat())
  'foo'(_@0) ->
    {'S', 'O'}.
  
  %% (`Tdummy -> nat())
  'foo2'(_@0) ->
    {'S', {'S', 'O'}}.
  
  %% nat()
  'bar'() ->
    'foo'('~ROCQ_PROP').
  
  %% ((`Tdummy -> nat()) -> nat())
  'apply_foo'(_f@0) ->
    _f@0('~ROCQ_PROP').
  
  %% nat()
  'baz'() ->
    'apply_foo'(fun 'foo'/1).
  
  %% ((`Tdummy -> (`Tdummy -> nat())) -> nat())
  'apply_foo2'(_f@0) ->
    _f@0('~ROCQ_PROP', '~ROCQ_PROP').
  
  %% nat()
  'baz2'() ->
    'apply_foo2'(fun(_@0, _@1) ->
                   'foo2'(_@1)
                 end).
  
  %% U()
  'vu'(_eta@0) ->
    'foo'(_eta@0).
  
  %% nat()
  'useu'() ->
    'vu'('~ROCQ_PROP').
  
  %% U()
  'lamu'(_@0) ->
    {'S', {'S', {'S', 'O'}}}.
  
  %% nat()
  'uselamu'() ->
    'lamu'('~ROCQ_PROP').
  
  %% (nat() -> (nat() -> nat()))
  'h'(_x@0, _@1) ->
    {'S', _x@0}.
  
  %% T2()
  'v2'() ->
    {'c2', fun(_x@0, _@1, _@2) ->
             'h'(_x@0, _@2)
           end}.
  
  %% (T2() -> nat())
  'use2'(_i@0) ->
    case _i@0 of
      {'c2', _f@1} ->
        _f@1({'S', 'O'}, '~ROCQ_PROP', {'S', {'S', 'O'}});
      'c20' ->
        'O'
    end.
  
  %% (nat() -> (nat() -> (nat() -> nat())))
  'g3'(_a@0, _@1, _@2) ->
    {'S', {'S', _a@0}}.
  
  %% T3()
  'v3'() ->
    {'c3', fun(_a@0, _@1, _b@2, _@3) ->
             'g3'(_a@0, {'S', _b@2}, _@3)
           end}.
  
  %% (T3() -> nat())
  'use3'(_i@0) ->
    case _i@0 of
      {'c3', _f@1} ->
        _f@1({'S', 'O'}, '~ROCQ_PROP', {'S', {'S', 'O'}},
             {'S',
              {'S', {'S', {'S', {'S', {'S', {'S', {'S', {'S', {'S', 'O'}}}}}}}}}});
      'c30' ->
        'O'
    end.
  

  $ erlc -W tnat.erl eta_wrapper.erl

  $ erl -noshell -eval 'R = try tnat:conv({eta_wrapper:use(eta_wrapper:v()), eta_wrapper:use(eta_wrapper:letL()), eta_wrapper:use(eta_wrapper:lamL()), eta_wrapper:use(eta_wrapper:etaL()), eta_wrapper:w1(), eta_wrapper:w2(5), eta_wrapper:w3(), eta_wrapper:ho(), eta_wrapper:bar(), eta_wrapper:baz(), eta_wrapper:baz2(), eta_wrapper:useu(), eta_wrapper:uselamu(), eta_wrapper:use2(eta_wrapper:v2()), eta_wrapper:use3(eta_wrapper:v3())}) catch C:E -> {C,E} end, io:format("~p~n", [R]), halt().'
  {1,2,2,1,1,5,1,2,1,1,2,1,3,2,3}
