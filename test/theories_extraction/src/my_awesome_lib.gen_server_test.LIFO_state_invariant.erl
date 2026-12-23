-module('my_awesome_lib.gen_server_test.LIFO_state_invariant').
-compile([no_auto_import, nowarn_unused_function]).
-export(['handle_call_valid'/0,
         'handle_info_valid'/0,
         'handle_cast_valid'/0,
         'init_valid'/0
         ]).

%% `Tdummy
'init_valid'() ->
  '~ROCQ_PROP'.

%% `Tdummy
'handle_cast_valid'() ->
  '~ROCQ_PROP'.

%% `Tdummy
'handle_info_valid'() ->
  '~ROCQ_PROP'.

%% `Tdummy
'handle_call_valid'() ->
  '~ROCQ_PROP'.

