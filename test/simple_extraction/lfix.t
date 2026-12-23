  $ . ./env.sh

Extract:

  $ rocq compile -I $TESTDIR lfix.v
  File "./lfix.v", line 36, characters 0-58:
  Warning: Setting extraction output directory by default to
  "$TESTCASE_ROOT".
  Use "Set Extraction Output Directory" or command line option
  "-output-directory" to set a different directory for extracted files to
  appear in. [extraction-default-directory,extraction,default]

  $ cat lfix.gluerl
  -module('lfix').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['t_lfix_named'/1, 't_lfix_captures'/1, 't_is_odd'/1]).
  
  %% (nat() -> bool())
  't_is_odd'(_a@0) ->
    (fun _fix@1(_odd@2, _n@3) ->
       case _n@3 of
         'O' ->
           _odd@2;
         {'S', _a@4} ->
           _fix@1('Corelib.Init.Datatypes':'negb'(_odd@2), _a@4)
       end
     end)('false', _a@0).
  
  %% (nat() -> nat())
  't_lfix_captures'(_x@0) ->
    _v@1 = 'Corelib.Init.Nat':'add'(_x@0, _x@0),
    (fun _fix@2(_n@3) ->
       case _n@3 of
         'O' ->
           'Corelib.Init.Nat':'add'(_x@0, _v@1);
         {'S', _a@4} ->
           _v@5 = 'Corelib.Init.Nat':'add'('Corelib.Init.Nat':'add'(_x@0, _v@1),
                                           _a@4),
           'Corelib.Init.Nat':'add'('Corelib.Init.Nat':'add'(_x@0, _v@5),
                                    _fix@2(_a@4))
       end
     end)(_x@0).
  
  %% (nat() -> prod(nat(), nat()))
  't_lfix_named'(_n@0) ->
    _v@1 = {'S', _n@0},
    _myfix@2 = fun _fix@3(_a@4, _b@5) ->
                 case _a@4 of
                   'O' ->
                     'Corelib.Init.Nat':'add'(_b@5, _v@1);
                   {'S', _@6} ->
                     _fix@3(_@6, {'S', _b@5})
                 end
               end,
    {'pair', _myfix@2(_n@0, _n@0), _myfix@2(_n@0, {'S', 'O'})}.
  













  $ unglue_erl.exe *.gluerl
  Corelib.Init.Datatypes
  Corelib.Init.Nat
  lfix


Compile:

  $ touch extr.hrl

  $ erlc +no_error_module_mismatch *.erl
