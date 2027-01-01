The parameter of a callback has no type in the MiniML.  It is applied
as Rocq wrote the application, to all of its arguments, which is only
sound if the application is saturated.  A partial application has no
Erlang arity; the visible cases are rejected.

Saturated applications of the callback parameter: compiled as calls
with all the arguments.  Expected: [10].

  $ rocq compile -I $TESTDIR eta_untyped_ok.v
  File "./eta_untyped_ok.v", line 17, characters 0-29:
  Error: In eta_untyped_ok.apply2: Cannot derive arity of a variable _g@1
  
  [1]
