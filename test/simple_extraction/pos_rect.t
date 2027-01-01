Local calls in custom extraction strings (the f/a form) and the
positive-eliminators pseudo-function:

  $ . ./env.sh

  $ rocq compile -I $TESTDIR pos_rect.v 2>/dev/null

  $ cat pos_rect.gluerl
  -module('pos_rect').
  -compile([no_auto_import, nowarn_unused_function]).
  -export(['use_rect'/2]).
  
  %% (nat() -> (positive() -> nat()))
  'use_rect'(_x@0, _p@1) ->
    fun(_eta@6) ->
      'match_on_positives_isnt_supported'(fun(_dummy@2, _dummy@3) ->
                                            _x@0
                                          end,
                                          fun(_dummy@4, _dummy@5) ->
                                            _x@0
                                          end, _x@0, _p@1, _eta@6)
    end.
  

  $ unglue_erl.exe pos_rect.gluerl
  pos_rect

  $ erlc pos_rect.erl
  pos_rect.erl:8:5: function match_on_positives_isnt_supported/5 undefined
  %    8|     'match_on_positives_isnt_supported'(fun(_dummy@2, _dummy@3) ->
  %     |     ^
  
  [1]

