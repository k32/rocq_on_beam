-module('my_awesome_lib.fmap.ZM.Raw.Proofs.L').
-compile([no_auto_import, nowarn_unused_function]).
-export(['at_least_one_then_f'/3,
         'at_least_one'/2,
         'map2_alt'/3,
         'fold_right_pair'/3,
         'combine'/2,
         'map2'/3,
         'map2_r'/2,
         'map2_l'/2,
         'option_cons'/3,
         'mapi'/2,
         'map'/2,
         'equal'/3,
         'fold'/3,
         'elements'/1,
         'remove'/2,
         'add'/3,
         'find'/2,
         'mem'/2,
         'is_empty'/1,
         'empty'/0
         ]).

%% t(_1)
'empty'() ->
  [].

%% (t(_1) -> bool())
'is_empty'(_l@0) ->
  case _l@0 of
    [] ->
      'true';
    [_dummy@1 | _dummy@2] ->
      'false'
  end.

%% (key() -> (t(_1) -> bool()))
'mem'(_k@0, _s@1) ->
  case _s@1 of
    [] ->
      'false';
    [_p@2 | _l@3] ->
      {_@4, _dummy@5} = _p@2,
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_k@0, _@4) of
        'LT' ->
          'false';
        'EQ' ->
          'true';
        'GT' ->
          'mem'(_k@0, _l@3)
      end
  end.

%% (key() -> (t(_1) -> option(_1)))
'find'(_k@0, _s@1) ->
  case _s@1 of
    [] ->
      'undefined';
    [_p@2 | _@3] ->
      {_@4, _x@5} = _p@2,
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_k@0, _@4) of
        'LT' ->
          'undefined';
        'EQ' ->
          {'value', _x@5};
        'GT' ->
          'find'(_k@0, _@3)
      end
  end.

%% (key() -> (_1 -> (t(_1) -> t(_1))))
'add'(_k@0, _x@1, _s@2) ->
  case _s@2 of
    [] ->
      [{_k@0, _x@1} | []];
    [_p@3 | _l@4] ->
      {_@5, _y@6} = _p@3,
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_k@0, _@5) of
        'LT' ->
          [{_k@0, _x@1} | _s@2];
        'EQ' ->
          [{_k@0, _x@1} | _l@4];
        'GT' ->
          [{_@5, _y@6} | 'add'(_k@0, _x@1, _l@4)]
      end
  end.

%% (key() -> (t(_1) -> t(_1)))
'remove'(_k@0, _s@1) ->
  case _s@1 of
    [] ->
      [];
    [_p@2 | _l@3] ->
      {_@4, _x@5} = _p@2,
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_k@0, _@4) of
        'LT' ->
          _s@1;
        'EQ' ->
          _l@3;
        'GT' ->
          [{_@4, _x@5} | 'remove'(_k@0, _l@3)]
      end
  end.

%% (t(_1) -> t(_1))
'elements'(_m@0) ->
  _m@0.

%% ((key() -> (_1 -> (_2 -> _2))) -> (t(_1) -> (_2 -> _2)))
'fold'(_f@0, _m@1, _acc@2) ->
  case _m@1 of
    [] ->
      _acc@2;
    [_p@3 | _@4] ->
      {_k@5, _e@6} = _p@3,
      'fold'(_f@0, _@4, _f@0(_k@5, _e@6, _acc@2))
  end.

%% ((_1 -> (_1 -> bool())) -> (t(_1) -> (t(_1) -> bool())))
'equal'(_cmp@0, _m@1, _@2) ->
  case _m@1 of
    [] ->
      case _@2 of
        [] ->
          'true';
        [_dummy@3 | _dummy@4] ->
          'false'
      end;
    [_p@5 | _l@6] ->
      {_x@7, _e@8} = _p@5,
      case _@2 of
        [] ->
          'false';
        [_p0@9 | _@10] ->
          {_@11, _@12} = _p0@9,
          case 'my_awesome_lib.fmap.Z_OT':'compare'(_x@7, _@11) of
            'EQ' ->
              (_cmp@0(_e@8, _@12)) andalso ('equal'(_cmp@0, _l@6, _@10));
            _ ->
              'false'
          end
      end
  end.

%% ((_1 -> _2) -> (t(_1) -> t(_2)))
'map'(_f@0, _m@1) ->
  case _m@1 of
    [] ->
      [];
    [_p@2 | _@3] ->
      {_k@4, _e@5} = _p@2,
      [{_k@4, _f@0(_e@5)} | 'map'(_f@0, _@3)]
  end.

%% ((key() -> (_1 -> _2)) -> (t(_1) -> t(_2)))
'mapi'(_f@0, _m@1) ->
  case _m@1 of
    [] ->
      [];
    [_p@2 | _@3] ->
      {_k@4, _e@5} = _p@2,
      [{_k@4, _f@0(_k@4, _e@5)} | 'mapi'(_f@0, _@3)]
  end.

%% (key() -> (option(_1) -> (list(prod(key(), _1)) -> list(prod(key(), _1)))))
'option_cons'(_k@0, _o@1, _l@2) ->
  case _o@1 of
    {'value', _e@3} ->
      [{_k@0, _e@3} | _l@2];
    'undefined' ->
      _l@2
  end.

%% ((option(_1) -> (option(_2) -> option(_3))) -> (t(_1) -> t(_3)))
'map2_l'(_f@0, _m@1) ->
  case _m@1 of
    [] ->
      [];
    [_p@2 | _l@3] ->
      {_k@4, _e@5} = _p@2,
      'option_cons'(_k@4, _f@0({'value', _e@5}, 'undefined'),
                    'map2_l'(_f@0, _l@3))
  end.

%% ((option(_1) -> (option(_2) -> option(_3))) -> (t(_2) -> t(_3)))
'map2_r'(_f@0, _@1) ->
  case _@1 of
    [] ->
      [];
    [_p@2 | _@3] ->
      {_k@4, _@5} = _p@2,
      'option_cons'(_k@4, _f@0('undefined', {'value', _@5}),
                    'map2_r'(_f@0, _@3))
  end.

%% ((option(_1) -> (option(_2) -> option(_3))) -> (t(_1) -> (t(_2) -> t(_3))))
'map2'(_f@0, _m@1, _eta@2) ->
  case _m@1 of
    [] ->
      'map2_r'(_f@0, _eta@2);
    [_p@3 | _l@4] ->
      {_k@5, _e@6} = _p@3,
      (fun _fix@7(_@8) ->
         case _@8 of
           [] ->
             'map2_l'(_f@0, _m@1);
           [_p@9 | _@10] ->
             {_@11, _@12} = _p@9,
             case 'my_awesome_lib.fmap.Z_OT':'compare'(_k@5, _@11) of
               'LT' ->
                 'option_cons'(_k@5, _f@0({'value', _e@6}, 'undefined'),
                               'map2'(_f@0, _l@4, _@8));
               'EQ' ->
                 'option_cons'(_k@5, _f@0({'value', _e@6}, {'value', _@12}),
                               'map2'(_f@0, _l@4, _@10));
               'GT' ->
                 'option_cons'(_@11, _f@0('undefined', {'value', _@12}),
                               _fix@7(_@10))
             end
         end
       end)(_eta@2)
  end.

%% (t(_1) -> (t(_2) -> t(prod(option(_1), option(_2)))))
'combine'(_m@0, _eta@1) ->
  case _m@0 of
    [] ->
      'map'(fun(_@2) ->
              {'undefined', {'value', _@2}}
            end, _eta@1);
    [_p@3 | _l@4] ->
      {_k@5, _e@6} = _p@3,
      (fun _fix@7(_@8) ->
         case _@8 of
           [] ->
             'map'(fun(_e@9) ->
                     {{'value', _e@9}, 'undefined'}
                   end, _m@0);
           [_p@10 | _@11] ->
             {_@12, _@13} = _p@10,
             case 'my_awesome_lib.fmap.Z_OT':'compare'(_k@5, _@12) of
               'LT' ->
                 [{_k@5, {{'value', _e@6}, 'undefined'}} |
                  'combine'(_l@4, _@8)];
               'EQ' ->
                 [{_k@5, {{'value', _e@6}, {'value', _@13}}} |
                  'combine'(_l@4, _@11)];
               'GT' ->
                 [{_@12, {'undefined', {'value', _@13}}} | _fix@7(_@11)]
             end
         end
       end)(_eta@1)
  end.

%% ((_1 -> (_2 -> (_3 -> _3))) -> (list(prod(_1, _2)) -> (_3 -> _3)))
'fold_right_pair'(_f@0, _l@1, _i@2) ->
  'Stdlib.Lists.List':'fold_right'(fun(_p@3, _@4) ->
                                     _f@0('Corelib.Init.Datatypes':'fst'(_p@3),
                                          'Corelib.Init.Datatypes':'snd'(_p@3),
                                          _@4)
                                   end, _i@2, _l@1).

%% ((option(_1) -> (option(_2) -> option(_3))) -> (t(_1) -> 
%%                                                 (t
%%                                                  (_2) -> list
%%                                                  (prod
%%                                                  (key(), _3)))))
'map2_alt'(_f@0, _m@1, _@2) ->
  _m0@3 = 'combine'(_m@1, _@2),
  _m1@4 = 'map'(fun(_p@5) ->
                  _f@0('Corelib.Init.Datatypes':'fst'(_p@5),
                       'Corelib.Init.Datatypes':'snd'(_p@5))
                end, _m0@3),
  'fold_right_pair'(fun 'option_cons'/3, _m1@4, []).

%% (option(_1) -> (option(_2) -> option(prod(option(_1), option(_2)))))
'at_least_one'(_o@0, _@1) ->
  case _o@0 of
    {'value', _dummy@2} ->
      {'value', {_o@0, _@1}};
    'undefined' ->
      case _@1 of
        {'value', _dummy@3} ->
          {'value', {_o@0, _@1}};
        'undefined' ->
          'undefined'
      end
  end.

%% ((option(_1) -> (option(_2) -> option(_3))) -> (option
%%                                                 (_1) -> 
%%                                                 (option
%%                                                  (_2) -> option
%%                                                  (_3))))
'at_least_one_then_f'(_f@0, _o@1, _@2) ->
  case _o@1 of
    {'value', _dummy@3} ->
      _f@0(_o@1, _@2);
    'undefined' ->
      case _@2 of
        {'value', _dummy@4} ->
          _f@0(_o@1, _@2);
        'undefined' ->
          'undefined'
      end
  end.

