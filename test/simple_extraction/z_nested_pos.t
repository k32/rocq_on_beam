TODO: a pattern on [positive] inside a [match] on [Z] compiles to the
pseudo-function that stands for "matching on [positive] isn't
supported" (see pos_rect.t); the module doesn't compile.  Matching on
the constructors of [Z] alone works (z_match is custom-extracted).

  $ . ./env.sh

  $ rocq compile -I $TESTDIR z_nested_pos.v

  $ unglue_erl.exe z_nested_pos.gluerl
  z_nested_pos

  $ erlc z_nested_pos.erl
  z_nested_pos.erl:11:26: function match_on_positives_isnt_supported/4 undefined
  %   11|                         (match_on_positives_isnt_supported)(fun(_dummy@2) ->
  %     |                          ^
  
  [1]
