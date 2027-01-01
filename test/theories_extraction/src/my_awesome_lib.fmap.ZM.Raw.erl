-module('my_awesome_lib.fmap.ZM.Raw').
-compile([no_auto_import, nowarn_unused_function]).
-export(['map2'/3,
         'map2_opt'/5,
         'map_option'/2,
         'mapi'/2,
         'map'/2,
         'equal'/3,
         'equal_end'/1,
         'equal_cont'/4,
         'equal_more'/5,
         'cons'/2,
         'enumeration_rec'/3,
         'enumeration_rect'/3,
         'fold'/3,
         'elements'/1,
         'elements_aux'/2,
         'concat'/2,
         'split'/2,
         't_right'/1,
         't_opt'/1,
         't_left'/1,
         'join'/4,
         'remove'/2,
         'merge'/2,
         'remove_min'/4,
         'add'/3,
         'bal'/4,
         'assert_false'/4,
         'create'/4,
         'find'/2,
         'mem'/2,
         'is_empty'/1,
         'empty'/0,
         'cardinal'/1,
         'height'/1,
         'tree_rec'/3,
         'tree_rect'/3
         ]).

%% (_2 -> ((tree(_1) -> (_2 -> (key() -> (_1 -> (tree
%%                                               (_1) -> 
%%                                               (_2 -> (t() -> _2))))))) -> 
%%         (tree(_1) -> _2)))
'tree_rect'(_Leaf@0, _Node@1, _t@2) ->
  case _t@2 of
    'Leaf' ->
      _Leaf@0;
    {'Node', _t0@3, _k@4, _e@5, _t1@6, _t2@7} ->
      _Node@1(_t0@3, 'tree_rect'(_Leaf@0, _Node@1, _t0@3), _k@4, _e@5, 
              _t1@6, 'tree_rect'(_Leaf@0, _Node@1, _t1@6), _t2@7)
  end.

%% (_2 -> ((tree(_1) -> (_2 -> (key() -> (_1 -> (tree
%%                                               (_1) -> 
%%                                               (_2 -> (t() -> _2))))))) -> 
%%         (tree(_1) -> _2)))
'tree_rec'(_Leaf@0, _Node@1, _t@2) ->
  case _t@2 of
    'Leaf' ->
      _Leaf@0;
    {'Node', _t0@3, _k@4, _e@5, _t1@6, _t2@7} ->
      _Node@1(_t0@3, 'tree_rec'(_Leaf@0, _Node@1, _t0@3), _k@4, _e@5, 
              _t1@6, 'tree_rec'(_Leaf@0, _Node@1, _t1@6), _t2@7)
  end.

%% (tree(_1) -> t())
'height'(_m@0) ->
  case _m@0 of
    'Leaf' ->
      'Stdlib.ZArith.Int.Z_as_Int':'_0'();
    {'Node', _dummy@1, _dummy@2, _dummy@3, _dummy@4, _h@5} ->
      _h@5
  end.

%% (tree(_1) -> nat())
'cardinal'(_m@0) ->
  case _m@0 of
    'Leaf' ->
      0;
    {'Node', _l@1, _dummy@2, _dummy@3, _r@4, _dummy@5} ->
      'erlang':'+'('erlang':'+'('cardinal'(_l@1), 'cardinal'(_r@4)), 1)
  end.

%% tree(_1)
'empty'() ->
  'Leaf'.

%% (tree(_1) -> bool())
'is_empty'(_m@0) ->
  case _m@0 of
    'Leaf' ->
      'true';
    {'Node', _dummy@1, _dummy@2, _dummy@3, _dummy@4, _dummy@5} ->
      'false'
  end.

%% (Z() -> (tree(_1) -> bool()))
'mem'(_x@0, _m@1) ->
  case _m@1 of
    'Leaf' ->
      'false';
    {'Node', _l@2, _y@3, _dummy@4, _r@5, _dummy@6} ->
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_x@0, _y@3) of
        'LT' ->
          'mem'(_x@0, _l@2);
        'EQ' ->
          'true';
        'GT' ->
          'mem'(_x@0, _r@5)
      end
  end.

%% (Z() -> (tree(_1) -> option(_1)))
'find'(_x@0, _m@1) ->
  case _m@1 of
    'Leaf' ->
      'undefined';
    {'Node', _l@2, _y@3, _d@4, _r@5, _dummy@6} ->
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_x@0, _y@3) of
        'LT' ->
          'find'(_x@0, _l@2);
        'EQ' ->
          {'value', _d@4};
        'GT' ->
          'find'(_x@0, _r@5)
      end
  end.

%% (tree(_1) -> (key() -> (_1 -> (tree(_1) -> tree(_1)))))
'create'(_l@0, _x@1, _e@2, _r@3) ->
  {'Node',
   _l@0,
   _x@1,
   _e@2,
   _r@3,
   'Stdlib.ZArith.Int.Z_as_Int':'add'('Stdlib.ZArith.Int.Z_as_Int':'max'
                                        ('height'(_l@0), 'height'(_r@3)),
                                      'Stdlib.ZArith.Int.Z_as_Int':'_1'())}.

%% (tree(_1) -> (key() -> (_1 -> (tree(_1) -> tree(_1)))))
'assert_false'(_eta@0, _eta@1, _eta@2, _eta@3) ->
  'create'(_eta@0, _eta@1, _eta@2, _eta@3).

%% (tree(_1) -> (key() -> (_1 -> (tree(_1) -> tree(_1)))))
'bal'(_l@0, _x@1, _d@2, _r@3) ->
  _hl@4 = 'height'(_l@0),
  _hr@5 = 'height'(_r@3),
  case 'Stdlib.ZArith.Int.Z_as_Int':'gt_le_dec'(_hl@4,
                                                'Stdlib.ZArith.Int.Z_as_Int':'add'
                                                  (_hr@5,
                                                   'Stdlib.ZArith.Int.Z_as_Int':'_2'
                                                     ())) of
    'true' ->
      case _l@0 of
        'Leaf' ->
          'assert_false'(_l@0, _x@1, _d@2, _r@3);
        {'Node', _ll@6, _lx@7, _ld@8, _lr@9, _dummy@10} ->
          case 'Stdlib.ZArith.Int.Z_as_Int':'ge_lt_dec'('height'(_ll@6),
                                                        'height'(_lr@9)) of
            'true' ->
              'create'(_ll@6, _lx@7, _ld@8, 'create'(_lr@9, _x@1, _d@2, _r@3));
            'false' ->
              case _lr@9 of
                'Leaf' ->
                  'assert_false'(_l@0, _x@1, _d@2, _r@3);
                {'Node', _lrl@11, _lrx@12, _lrd@13, _lrr@14, _dummy@15} ->
                  'create'('create'(_ll@6, _lx@7, _ld@8, _lrl@11), _lrx@12,
                           _lrd@13, 'create'(_lrr@14, _x@1, _d@2, _r@3))
              end
          end
      end;
    'false' ->
      case 'Stdlib.ZArith.Int.Z_as_Int':'gt_le_dec'(_hr@5,
                                                    'Stdlib.ZArith.Int.Z_as_Int':'add'
                                                      (_hl@4,
                                                       'Stdlib.ZArith.Int.Z_as_Int':'_2'
                                                         ())) of
        'true' ->
          case _r@3 of
            'Leaf' ->
              'assert_false'(_l@0, _x@1, _d@2, _r@3);
            {'Node', _rl@16, _rx@17, _rd@18, _rr@19, _dummy@20} ->
              case 'Stdlib.ZArith.Int.Z_as_Int':'ge_lt_dec'('height'(_rr@19),
                                                            'height'(_rl@16)) of
                'true' ->
                  'create'('create'(_l@0, _x@1, _d@2, _rl@16), _rx@17,
                           _rd@18, _rr@19);
                'false' ->
                  case _rl@16 of
                    'Leaf' ->
                      'assert_false'(_l@0, _x@1, _d@2, _r@3);
                    {'Node', _rll@21, _rlx@22, _rld@23, _rlr@24, _dummy@25} ->
                      'create'('create'(_l@0, _x@1, _d@2, _rll@21), _rlx@22,
                               _rld@23,
                               'create'(_rlr@24, _rx@17, _rd@18, _rr@19))
                  end
              end
          end;
        'false' ->
          'create'(_l@0, _x@1, _d@2, _r@3)
      end
  end.

%% (key() -> (_1 -> (tree(_1) -> tree(_1))))
'add'(_x@0, _d@1, _m@2) ->
  case _m@2 of
    'Leaf' ->
      {'Node',
       'Leaf',
       _x@0,
       _d@1,
       'Leaf',
       'Stdlib.ZArith.Int.Z_as_Int':'_1'()};
    {'Node', _l@3, _y@4, _@5, _r@6, _h@7} ->
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_x@0, _y@4) of
        'LT' ->
          'bal'('add'(_x@0, _d@1, _l@3), _y@4, _@5, _r@6);
        'EQ' ->
          {'Node', _l@3, _y@4, _d@1, _r@6, _h@7};
        'GT' ->
          'bal'(_l@3, _y@4, _@5, 'add'(_x@0, _d@1, _r@6))
      end
  end.

%% (tree(_1) -> (key() -> (_1 -> (tree(_1) -> prod(tree(_1), prod(key(), _1))))))
'remove_min'(_l@0, _x@1, _d@2, _r@3) ->
  case _l@0 of
    'Leaf' ->
      {_r@3, {_x@1, _d@2}};
    {'Node', _ll@4, _lx@5, _ld@6, _lr@7, _dummy@8} ->
      {_@9, _m@10} = 'remove_min'(_ll@4, _lx@5, _ld@6, _lr@7),
      {'bal'(_@9, _x@1, _d@2, _r@3), _m@10}
  end.

%% (tree(_1) -> (tree(_1) -> tree(_1)))
'merge'(_s1@0, _s2@1) ->
  case _s1@0 of
    'Leaf' ->
      _s2@1;
    {'Node', _dummy@2, _dummy@3, _dummy@4, _dummy@5, _dummy@6} ->
      case _s2@1 of
        'Leaf' ->
          _s1@0;
        {'Node', _l2@7, _x2@8, _d2@9, _r2@10, _dummy@11} ->
          {_@12, _p@13} = 'remove_min'(_l2@7, _x2@8, _d2@9, _r2@10),
          {_x@14, _d@15} = _p@13,
          'bal'(_s1@0, _x@14, _d@15, _@12)
      end
  end.

%% (Z() -> (tree(_1) -> tree(_1)))
'remove'(_x@0, _m@1) ->
  case _m@1 of
    'Leaf' ->
      'Leaf';
    {'Node', _l@2, _y@3, _d@4, _r@5, _dummy@6} ->
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_x@0, _y@3) of
        'LT' ->
          'bal'('remove'(_x@0, _l@2), _y@3, _d@4, _r@5);
        'EQ' ->
          'merge'(_l@2, _r@5);
        'GT' ->
          'bal'(_l@2, _y@3, _d@4, 'remove'(_x@0, _r@5))
      end
  end.

%% (tree(_1) -> (key() -> (_1 -> (tree(_1) -> tree(_1)))))
'join'(_l@0, _eta@1, _eta@2, _eta@3) ->
  case _l@0 of
    'Leaf' ->
      'add'(_eta@1, _eta@2, _eta@3);
    {'Node', _ll@4, _lx@5, _ld@6, _lr@7, _lh@8} ->
      (fun(_x@9, _d@10, _@11) ->
         (fun _fix@12(_r@13) ->
            case _r@13 of
              'Leaf' ->
                'add'(_x@9, _d@10, _l@0);
              {'Node', _rl@14, _rx@15, _rd@16, _rr@17, _rh@18} ->
                case 'Stdlib.ZArith.Int.Z_as_Int':'gt_le_dec'(_lh@8,
                                                              'Stdlib.ZArith.Int.Z_as_Int':'add'
                                                                (_rh@18,
                                                                 'Stdlib.ZArith.Int.Z_as_Int':'_2'
                                                                   ())) of
                  'true' ->
                    'bal'(_ll@4, _lx@5, _ld@6,
                          'join'(_lr@7, _x@9, _d@10, _r@13));
                  'false' ->
                    case 'Stdlib.ZArith.Int.Z_as_Int':'gt_le_dec'(_rh@18,
                                                                  'Stdlib.ZArith.Int.Z_as_Int':'add'
                                                                    (_lh@8,
                                                                    'Stdlib.ZArith.Int.Z_as_Int':'_2'
                                                                    ())) of
                      'true' ->
                        'bal'(_fix@12(_rl@14), _rx@15, _rd@16, _rr@17);
                      'false' ->
                        'create'(_l@0, _x@9, _d@10, _r@13)
                    end
                end
            end
          end)(_@11)
       end)(_eta@1, _eta@2, _eta@3)
  end.

%% (triple(_1) -> tree(_1))
't_left'(_t@0) ->
  {'mktriple', _t_left@1, _dummy@2, _dummy@3} = _t@0,
  _t_left@1.

%% (triple(_1) -> option(_1))
't_opt'(_t@0) ->
  {'mktriple', _dummy@1, _t_opt@2, _dummy@3} = _t@0,
  _t_opt@2.

%% (triple(_1) -> tree(_1))
't_right'(_t@0) ->
  {'mktriple', _dummy@1, _dummy@2, _t_right@3} = _t@0,
  _t_right@3.

%% (Z() -> (tree(_1) -> triple(_1)))
'split'(_x@0, _m@1) ->
  case _m@1 of
    'Leaf' ->
      {'mktriple', 'Leaf', 'undefined', 'Leaf'};
    {'Node', _l@2, _y@3, _d@4, _r@5, _dummy@6} ->
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_x@0, _y@3) of
        'LT' ->
          {'mktriple', _ll@7, _o@8, _rl@9} = 'split'(_x@0, _l@2),
          {'mktriple', _ll@7, _o@8, 'join'(_rl@9, _y@3, _d@4, _r@5)};
        'EQ' ->
          {'mktriple', _l@2, {'value', _d@4}, _r@5};
        'GT' ->
          {'mktriple', _rl@10, _o@11, _rr@12} = 'split'(_x@0, _r@5),
          {'mktriple', 'join'(_l@2, _y@3, _d@4, _rl@10), _o@11, _rr@12}
      end
  end.

%% (tree(_1) -> (tree(_1) -> tree(_1)))
'concat'(_m1@0, _m2@1) ->
  case _m1@0 of
    'Leaf' ->
      _m2@1;
    {'Node', _dummy@2, _dummy@3, _dummy@4, _dummy@5, _dummy@6} ->
      case _m2@1 of
        'Leaf' ->
          _m1@0;
        {'Node', _l2@7, _x2@8, _d2@9, _r2@10, _dummy@11} ->
          {_@12, _xd@13} = 'remove_min'(_l2@7, _x2@8, _d2@9, _r2@10),
          'join'(_m1@0, 'Corelib.Init.Datatypes':'fst'(_xd@13),
                 'Corelib.Init.Datatypes':'snd'(_xd@13), _@12)
      end
  end.

%% (list(prod(key(), _1)) -> (tree(_1) -> list(prod(key(), _1))))
'elements_aux'(_acc@0, _m@1) ->
  case _m@1 of
    'Leaf' ->
      _acc@0;
    {'Node', _l@2, _x@3, _d@4, _r@5, _dummy@6} ->
      'elements_aux'([{_x@3, _d@4} | 'elements_aux'(_acc@0, _r@5)], _l@2)
  end.

%% (tree(_1) -> list(prod(key(), _1)))
'elements'(_eta@0) ->
  'elements_aux'([], _eta@0).

%% ((key() -> (_1 -> (_2 -> _2))) -> (tree(_1) -> (_2 -> _2)))
'fold'(_f@0, _m@1, _a@2) ->
  case _m@1 of
    'Leaf' ->
      _a@2;
    {'Node', _l@3, _x@4, _d@5, _r@6, _dummy@7} ->
      'fold'(_f@0, _r@6, _f@0(_x@4, _d@5, 'fold'(_f@0, _l@3, _a@2)))
  end.

%% (_2 -> ((key() -> (_1 -> (tree(_1) -> (enumeration(_1) -> (_2 -> _2))))) -> 
%%         (enumeration(_1) -> _2)))
'enumeration_rect'(_End@0, _More@1, _e@2) ->
  case _e@2 of
    'End' ->
      _End@0;
    {'More', _k@3, _e0@4, _t@5, _e1@6} ->
      _More@1(_k@3, _e0@4, _t@5, _e1@6,
              'enumeration_rect'(_End@0, _More@1, _e1@6))
  end.

%% (_2 -> ((key() -> (_1 -> (tree(_1) -> (enumeration(_1) -> (_2 -> _2))))) -> 
%%         (enumeration(_1) -> _2)))
'enumeration_rec'(_End@0, _More@1, _e@2) ->
  case _e@2 of
    'End' ->
      _End@0;
    {'More', _k@3, _e0@4, _t@5, _e1@6} ->
      _More@1(_k@3, _e0@4, _t@5, _e1@6,
              'enumeration_rec'(_End@0, _More@1, _e1@6))
  end.

%% (tree(_1) -> (enumeration(_1) -> enumeration(_1)))
'cons'(_m@0, _e@1) ->
  case _m@0 of
    'Leaf' ->
      _e@1;
    {'Node', _l@2, _x@3, _d@4, _r@5, _dummy@6} ->
      'cons'(_l@2, {'More', _x@3, _d@4, _r@5, _e@1})
  end.

%% ((_1 -> (_1 -> bool())) -> (Z() -> (_1 -> ((enumeration(_1) -> bool()) -> 
%%                                            (enumeration
%%                                             (_1) -> bool
%%                                             ())))))
'equal_more'(_cmp@0, _x1@1, _d1@2, _cont@3, _e2@4) ->
  case _e2@4 of
    'End' ->
      'false';
    {'More', _x2@5, _d2@6, _r2@7, _e2@8} ->
      case 'my_awesome_lib.fmap.Z_OT':'compare'(_x1@1, _x2@5) of
        'EQ' ->
          case _cmp@0(_d1@2, _d2@6) of
            'true' ->
              _cont@3('cons'(_r2@7, _e2@8));
            'false' ->
              'false'
          end;
        _ ->
          'false'
      end
  end.

%% ((_1 -> (_1 -> bool())) -> (tree(_1) -> ((enumeration(_1) -> bool()) -> 
%%                                          (enumeration
%%                                           (_1) -> bool
%%                                           ()))))
'equal_cont'(_cmp@0, _m1@1, _cont@2, _e2@3) ->
  case _m1@1 of
    'Leaf' ->
      _cont@2(_e2@3);
    {'Node', _l1@4, _x1@5, _d1@6, _r1@7, _dummy@8} ->
      'equal_cont'(_cmp@0, _l1@4,
                   fun(_eta@10) ->
                     'equal_more'(_cmp@0, _x1@5, _d1@6,
                                  fun(_eta@9) ->
                                    'equal_cont'(_cmp@0, _r1@7, _cont@2,
                                                 _eta@9)
                                  end, _eta@10)
                   end, _e2@3)
  end.

%% (enumeration(_1) -> bool())
'equal_end'(_e2@0) ->
  case _e2@0 of
    'End' ->
      'true';
    {'More', _dummy@1, _dummy@2, _dummy@3, _dummy@4} ->
      'false'
  end.

%% ((_1 -> (_1 -> bool())) -> (tree(_1) -> (tree(_1) -> bool())))
'equal'(_cmp@0, _m1@1, _m2@2) ->
  'equal_cont'(_cmp@0, _m1@1, fun 'equal_end'/1, 'cons'(_m2@2, 'End')).

%% ((_1 -> _2) -> (tree(_1) -> tree(_2)))
'map'(_f@0, _m@1) ->
  case _m@1 of
    'Leaf' ->
      'Leaf';
    {'Node', _l@2, _x@3, _d@4, _r@5, _h@6} ->
      {'Node', 'map'(_f@0, _l@2), _x@3, _f@0(_d@4), 'map'(_f@0, _r@5), _h@6}
  end.

%% ((key() -> (_1 -> _2)) -> (tree(_1) -> tree(_2)))
'mapi'(_f@0, _m@1) ->
  case _m@1 of
    'Leaf' ->
      'Leaf';
    {'Node', _l@2, _x@3, _d@4, _r@5, _h@6} ->
      {'Node',
       'mapi'(_f@0, _l@2),
       _x@3,
       _f@0(_x@3, _d@4),
       'mapi'(_f@0, _r@5),
       _h@6}
  end.

%% ((key() -> (_1 -> option(_2))) -> (tree(_1) -> tree(_2)))
'map_option'(_f@0, _m@1) ->
  case _m@1 of
    'Leaf' ->
      'Leaf';
    {'Node', _l@2, _x@3, _d@4, _r@5, _dummy@6} ->
      case _f@0(_x@3, _d@4) of
        {'value', _@7} ->
          'join'('map_option'(_f@0, _l@2), _x@3, _@7,
                 'map_option'(_f@0, _r@5));
        'undefined' ->
          'concat'('map_option'(_f@0, _l@2), 'map_option'(_f@0, _r@5))
      end
  end.

%% ((key() -> (_1 -> (option(_2) -> option(_3)))) -> 
%%  ((tree(_1) -> tree(_3)) -> ((tree(_2) -> tree(_3)) -> 
%%                              (tree(_1) -> (tree(_2) -> tree(_3))))))
'map2_opt'(_f@0, _mapl@1, _mapr@2, _m1@3, _m2@4) ->
  case _m1@3 of
    'Leaf' ->
      _mapr@2(_m2@4);
    {'Node', _l1@5, _x1@6, _d1@7, _r1@8, _dummy@9} ->
      case _m2@4 of
        'Leaf' ->
          _mapl@1(_m1@3);
        {'Node', _dummy@10, _dummy@11, _dummy@12, _dummy@13, _dummy@14} ->
          {'mktriple', _@15, _o2@16, _@17} = 'split'(_x1@6, _m2@4),
          case _f@0(_x1@6, _d1@7, _o2@16) of
            {'value', _e@18} ->
              'join'('map2_opt'(_f@0, _mapl@1, _mapr@2, _l1@5, _@15), 
                     _x1@6, _e@18,
                     'map2_opt'(_f@0, _mapl@1, _mapr@2, _r1@8, _@17));
            'undefined' ->
              'concat'('map2_opt'(_f@0, _mapl@1, _mapr@2, _l1@5, _@15),
                       'map2_opt'(_f@0, _mapl@1, _mapr@2, _r1@8, _@17))
          end
      end
  end.

%% ((option(_1) -> (option(_2) -> option(_3))) -> (tree
%%                                                 (_1) -> 
%%                                                 (tree
%%                                                  (_2) -> tree
%%                                                  (_3))))
'map2'(_f@0, _eta@1, _eta@2) ->
  'map2_opt'(fun(_dummy@3, _d@4, _o@5) ->
               _f@0({'value', _d@4}, _o@5)
             end,
             fun(_eta@8) ->
               'map_option'(fun(_dummy@6, _d@7) ->
                              _f@0({'value', _d@7}, 'undefined')
                            end, _eta@8)
             end,
             fun(_eta@11) ->
               'map_option'(fun(_dummy@9, _@10) ->
                              _f@0('undefined', {'value', _@10})
                            end, _eta@11)
             end, _eta@1, _eta@2).

