A top-level function with a leading logical argument is stored in a
constructor field whose type still has it.  The arity computed from
the field type (2) disagrees with the arity of the stored value (1):
the extraction succeeds, but the generated code crashes at runtime
with [badarity].  Expected: [5].

  $ . ./env.sh

  $ rocq compile -I $TESTDIR eta_logical_arg.v
  File "./eta_logical_arg.v", line 23, characters 0-26:
  Error: In eta_logical_arg.use: 1 extra argument(s) are applied to 
  _g@1 ('~ROCQ_PROP', {'S', 'O'})
  
  [1]
