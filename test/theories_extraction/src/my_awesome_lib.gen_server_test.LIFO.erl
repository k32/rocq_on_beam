-module('my_awesome_lib.gen_server_test.LIFO').
-compile([no_auto_import, nowarn_unused_function]).
-export(['adrop'/1,
         'apush'/2,
         'get_len'/1,
         'pop'/1,
         'push'/2,
         'handle_info'/2,
         'handle_call'/3,
         'handle_cast'/2,
         'init'/1,
         'Info_rec'/2,
         'Info_rect'/2,
         'Cast_rec'/3,
         'Cast_rect'/3,
         'Call_rec'/4,
         'Call_rect'/4,
         'len'/1,
         'data'/1
         ]).

%% (State() -> list(nat()))
'data'(_s@0) ->
  {'Build_State', _data@1, _dummy@2} = _s@0,
  _data@1.

%% (State() -> nat())
'len'(_s@0) ->
  {'Build_State', _dummy@1, _len@2} = _s@0,
  _len@2.

%% (_1 -> (_1 -> ((nat() -> _1) -> (Call() -> _1))))
'Call_rect'(_c_pop@0, _c_get_len@1, _c_push@2, _c@3) ->
  case _c@3 of
    'c_pop' ->
      _c_pop@0;
    'c_get_len' ->
      _c_get_len@1;
    {'c_push', _n@4} ->
      _c_push@2(_n@4)
  end.

%% (_1 -> (_1 -> ((nat() -> _1) -> (Call() -> _1))))
'Call_rec'(_c_pop@0, _c_get_len@1, _c_push@2, _c@3) ->
  case _c@3 of
    'c_pop' ->
      _c_pop@0;
    'c_get_len' ->
      _c_get_len@1;
    {'c_push', _n@4} ->
      _c_push@2(_n@4)
  end.

%% ((nat() -> _1) -> (_1 -> (Cast() -> _1)))
'Cast_rect'(_c_apush@0, _c_adrop@1, _c@2) ->
  case _c@2 of
    {'c_apush', _n@3} ->
      _c_apush@0(_n@3);
    'c_adrop' ->
      _c_adrop@1
  end.

%% ((nat() -> _1) -> (_1 -> (Cast() -> _1)))
'Cast_rec'(_c_apush@0, _c_adrop@1, _c@2) ->
  case _c@2 of
    {'c_apush', _n@3} ->
      _c_apush@0(_n@3);
    'c_adrop' ->
      _c_adrop@1
  end.

%% ((bool() -> _1) -> (Info() -> _1))
'Info_rect'(_flush@0, _eta@1) ->
  _flush@0(_eta@1).

%% ((bool() -> _1) -> (Info() -> _1))
'Info_rec'(_flush@0, _eta@1) ->
  _flush@0(_eta@1).

%% GenServerT()
't'() ->
  'Build_GenServerT'.

%% (init_arg_t() -> init_res())
'init'(_l@0) ->
  {'ok', {'Build_State', _l@0, 'erlang':'length'(_l@0)}}.

%% (cast_t() -> (state_t() -> handle_cast_res()))
'handle_cast'(_cast@0, _s@1) ->
  {'Build_State', _d@2, _l@3} = _s@1,
  case _cast@0 of
    {'c_apush', _n@4} ->
      _@5 = {'Build_State', [_n@4 | _d@2], 'erlang':'+'(_l@3, 1)},
      {'noreply', _@5};
    'c_adrop' ->
      case _d@2 of
        [] ->
          {'noreply', _s@1};
        [_dummy@6 | _d@7] ->
          _@8 = {'Build_State', _d@7, 'rocq_shim':'nat_sub'(_l@3, 1)},
          {'noreply', _@8}
      end
  end.

%% (call_t() -> (_1 -> (state_t() -> call_res())))
'handle_call'(_call@0, _dummy@1, _s@2) ->
  {'Build_State', _d@3, _l@4} = _s@2,
  case _call@0 of
    'c_pop' ->
      case _d@3 of
        [] ->
          {'reply', 'undefined', _s@2};
        [_n@5 | _d@6] ->
          _@7 = {'Build_State', _d@6, 'rocq_shim':'nat_sub'(_l@4, 1)},
          {'reply', {'value', _n@5}, _@7}
      end;
    'c_get_len' ->
      {'reply', _l@4, _s@2};
    {'c_push', _n@8} ->
      _@9 = {'Build_State', [_n@8 | _d@3], 'erlang':'+'(_l@4, 1)},
      {'reply', 'ok', _@9}
  end.

%% (info_t() -> (state_t() -> info_res()))
'handle_info'(_dummy@0, _dummy@1) ->
  _@2 = {'Build_State', [], 0},
  {'noreply', _@2}.

%% (ServerRef() -> (nat() -> unit()))
'push'(_server@0, _n@1) ->
  'gen_server':'call'(_server@0, {'c_push', _n@1}, 'infinity').

%% (ServerRef() -> option(nat()))
'pop'(_server@0) ->
  'gen_server':'call'(_server@0, 'c_pop', 'infinity').

%% (ServerRef() -> nat())
'get_len'(_server@0) ->
  'gen_server':'call'(_server@0, 'c_get_len', 'infinity').

%% (ServerRef() -> (nat() -> unit()))
'apush'(_server@0, _n@1) ->
  'gen_server':'cast'(_server@0, {'c_apush', _n@1}).

%% (ServerRef() -> unit())
'adrop'(_server@0) ->
  'gen_server':'cast'(_server@0, 'c_adrop').

