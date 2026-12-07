-module('Dune_Extraction_lib.theories.gen_server_test.LIFO').
-compile(no_auto_import).
-export(['adrop'/1,
         'apush'/2,
         'get_len'/1,
         'pop'/1,
         'push'/2,
         'handle_info'/2,
         'handle_call'/3,
         'handle_cast'/2,
         'init'/1,
         'Info_rec'/1,
         'Info_rect'/1,
         'Cast_rec'/3,
         'Cast_rect'/3,
         'Call_rec'/4,
         'Call_rect'/4,
         'len'/1,
         'data'/1
         ]).

'data'(_s@0) ->
  case _s@0 of
    {'Build_State', _data@1, _@2} ->
      _data@1
  end.

'len'(_s@0) ->
  case _s@0 of
    {'Build_State', _@1, _len@2} ->
      _len@2
  end.

'Call_rect'(_@0, _@1, _@2, _c@3) ->
  case _c@3 of
    'c_pop' ->
      _@0;
    'c_get_len' ->
      _@1;
    {'c_push', _n@4} ->
      _@2(_n@4)
  end.

'Call_rec'(_@0, _@1, _@2, _c@3) ->
  case _c@3 of
    'c_pop' ->
      _@0;
    'c_get_len' ->
      _@1;
    {'c_push', _n@4} ->
      _@2(_n@4)
  end.

'Cast_rect'(_@0, _@1, _c@2) ->
  case _c@2 of
    {'c_apush', _n@3} ->
      _@0(_n@3);
    'c_adrop' ->
      _@1
  end.

'Cast_rec'(_@0, _@1, _c@2) ->
  case _c@2 of
    {'c_apush', _n@3} ->
      _@0(_n@3);
    'c_adrop' ->
      _@1
  end.

'Info_rect'(_flush@0) ->
  _flush@0.

'Info_rec'(_flush@0) ->
  _flush@0.

't'() ->
  'Build_GenServerT'.

'init'(_l@0) ->
  {'ok', {'Build_State', _l@0, 'erlang':'length'(_l@0)}}.

'handle_cast'(_cast@0, _s@1) ->
  case _s@1 of
    {'Build_State', _d@2, _l@3} ->
      case _cast@0 of
        {'c_apush', _n@4} ->
          _@5 = {'Build_State',
                 [_n@4 | _d@2],
                 'erlang':'+'(_l@3, 'erlang':'+'(0, 1))},
          {'noreply', _@5};
        'c_adrop' ->
          case _d@2 of
            [] ->
              {'noreply', _s@1};
            [_@6 | _d@7] ->
              _@8 = {'Build_State',
                     _d@7,
                     'rocq_shim':'nat_sub'(_l@3, 'erlang':'+'(0, 1))},
              {'noreply', _@8}
          end
      end
  end.

'handle_call'(_call@0, _@1, _s@2) ->
  case _s@2 of
    {'Build_State', _d@3, _l@4} ->
      case _call@0 of
        'c_pop' ->
          case _d@3 of
            [] ->
              {'reply', 'undefined', _s@2};
            [_n@5 | _d@6] ->
              _@7 = {'Build_State',
                     _d@6,
                     'rocq_shim':'nat_sub'(_l@4, 'erlang':'+'(0, 1))},
              {'reply', {'value', _n@5}, _@7}
          end;
        'c_get_len' ->
          {'reply', _l@4, _s@2};
        {'c_push', _n@8} ->
          _@9 = {'Build_State',
                 [_n@8 | _d@3],
                 'erlang':'+'(_l@4, 'erlang':'+'(0, 1))},
          {'reply', 'ok', _@9}
      end
  end.

'handle_info'(_@0, _@1) ->
  _@2 = {'Build_State', [], 0},
  {'noreply', _@2}.

'push'(_server@0, _n@1) ->
  'gen_server':'call'(_server@0, {'c_push', _n@1}, 'infinity').

'pop'(_server@0) ->
  'gen_server':'call'(_server@0, 'c_pop', 'infinity').

'get_len'(_server@0) ->
  'gen_server':'call'(_server@0, 'c_get_len', 'infinity').

'apush'(_server@0, _n@1) ->
  'gen_server':'cast'(_server@0, {'c_apush', _n@1}).

'adrop'(_server@0) ->
  'gen_server':'cast'(_server@0, 'c_adrop').

