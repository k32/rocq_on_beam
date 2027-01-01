A local fixpoint with a function-typed parameter partially applied in
its body: the parameter takes the arity of the argument the fixpoint is
applied to, and [g I] is eta-expanded.  Expected: [8].

  $ rocq compile -I $TESTDIR eta_local_fix.v
  File "./eta_local_fix.v", line 21, characters 0-39:
  Error:
  In eta_local_fix.local_fix_param: Cannot derive arity of a variable 
  _MLapp@2
  
  [1]
