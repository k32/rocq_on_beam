(** * Typeclasses and instances

    Typeclasses need no support of their own: a class is a record, an
    instance a value of it, a method a projection, and typeclass
    resolution turns a method call into the projection applied to the
    instance, dictionary passing.  What the extraction does with that:

    - a class with one field is a singleton inductive: the instance is
      the method itself, and the projection is the identity;
    - a class with several fields is a record: the instance is a
      tuple and the projections matches;
    - an instance with parameters (including other instances) is a
      function of them; typeclass resolution builds the dictionary at
      the call;
    - a section variable that is an instance becomes an argument, and
      the caller passes the dictionary;
    - an instance whose class has one field has a function type, so as
      any curried chain it is flattened: [list_size] takes the
      instance of [A] and the list together.  From Erlang, the
      dictionary of a compound instance is therefore a closure built
      by hand, as the extracted code builds it at each call
      ([tc_size_prod]).

    Same oracle pattern as [edge_cases.v]: the functions under test
    come with [res_f = (f, f_cases)], the cases computed by Rocq itself;
    the Erlang side is [test/theories_extraction/test/typeclasses_tests.erl].
    *)

From rocq_on_beam_theories Require Import erlang.
From Stdlib Require Import List ZArith.
Import ListNotations.
Open Scope nat_scope.

Definition oracle {A B : Type} (f : A -> B) (args : list A) : list (A * B) :=
  map (fun a => (a, f a)) args.

(** ** One-field classes: the instance is the method *)

Class Size (A : Type) := { size : A -> nat }.

Definition nat_size_aux (n : nat) : nat := n.
Instance nat_size : Size nat := {| size := nat_size_aux |}.

Definition bool_size_aux (b : bool) : nat := if b then 1 else 0.
Instance bool_size : Size bool := {| size := bool_size_aux |}.

(* The instance of [list A] takes the instance of [A]. *)
Definition list_size_aux {A} `{Size A} (l : list A) : nat :=
  fold_right (fun x acc => size x + acc) 0 l.
Instance list_size {A} `{Size A} : Size (list A) := {| size := list_size_aux |}.

Definition prod_size_aux {A B} `{Size A} `{Size B} (p : A * B) : nat :=
  size (fst p) * size (snd p).
Instance prod_size {A B} `{Size A} `{Size B} : Size (A * B) := {| size := prod_size_aux |}.

Class Semigroup (A : Type) := { append : A -> A -> A }.
Instance nat_sg : Semigroup nat := {| append := Nat.add |}.
Instance list_sg {A} : Semigroup (list A) := {| append := @app A |}.

Class Convert (A B : Type) := { convert : A -> B }.
Instance n2z : Convert nat Z := {| convert := Z.of_nat |}.
Instance z2n : Convert Z nat := {| convert := Z.to_nat |}.

(** ** Two fields: the instance is a record *)

Class Counted (A : Type) := { count : A -> nat; total : nat }.
Instance nat_counted : Counted nat := {| count := fun n => n; total := 100 |}.

(** ** A function polymorphic in the instance

    The instance is a section variable: it becomes an argument, and
    the caller of [tc_size_poly] passes the dictionary chosen by
    typeclass resolution. *)

Section S.
  Context {A : Type} `{Size A}.
  Definition tc_size_poly (l : list A) : nat := size l + length l.
End S.

(** ** Functions under test *)

Definition tc_size (n : nat) : nat := size n.
Definition tc_size_cases := Eval vm_compute in oracle tc_size [0; 7; 1000].
Definition res_tc_size := (tc_size, tc_size_cases).

Definition tc_size_bool (b : bool) : nat := size b.
Definition tc_size_bool_cases := Eval vm_compute in oracle tc_size_bool [true; false].
Definition res_tc_size_bool := (tc_size_bool, tc_size_bool_cases).

Definition tc_size_list (l : list nat) : nat := size l.
Definition tc_size_list_cases := Eval vm_compute in oracle tc_size_list [[]; [1]; [1; 2; 3]].
Definition res_tc_size_list := (tc_size_list, tc_size_list_cases).

(* Nested dictionaries: [prod_size bool_size (list_size nat_size)]. *)
Definition tc_size_prod (b : bool) (l : list nat) : nat := size (b, l).
Definition tc_size_prod_cases := Eval vm_compute in oracle (uncurry tc_size_prod)
  [((true : bool), [1; 2]); (false, []); (true, []); (false, [4; 5; 6])].
Definition res_tc_size_prod := (tc_size_prod, tc_size_prod_cases).

(* The method as a value. *)
Definition tc_map_size (l : list nat) : list nat := map size l.
Definition tc_map_size_cases := Eval vm_compute in oracle tc_map_size [[1; 2]; []; [7]].
Definition res_tc_map_size := (tc_map_size, tc_map_size_cases).

Definition tc_append (a b : list nat) : list nat := append a b.
Definition tc_append_cases := Eval vm_compute in oracle (uncurry tc_append)
  [([1; 2], [3]); ([], [1]); ([1], [])].
Definition res_tc_append := (tc_append, tc_append_cases).

(* A partially applied method has a function type; as every curried
   chain, it is flattened: the extracted function takes the key and
   the remaining argument together. *)
Definition tc_append_partial (k : nat) : list nat -> list nat := append [k].
Definition tc_append_partial_cases := Eval vm_compute in oracle (uncurry tc_append_partial)
  [(1, [5]); (1, []); (7, [7; 8]); (0, [0; 0])].
Definition res_tc_append_partial := (tc_append_partial, tc_append_partial_cases).

Definition tc_convert_n2z (n : nat) : Z := convert n.
Definition tc_convert_n2z_cases := Eval vm_compute in oracle tc_convert_n2z [0; 5].
Definition res_tc_convert_n2z := (tc_convert_n2z, tc_convert_n2z_cases).

Definition tc_convert_z2n (z : Z) : nat := convert z.
Definition tc_convert_z2n_cases := Eval vm_compute in oracle tc_convert_z2n [(0 : Z); (-4)%Z; (7 : Z)].
Definition res_tc_convert_z2n := (tc_convert_z2n, tc_convert_z2n_cases).

(* Two instances in a row. *)
Definition tc_roundtrip (n : nat) : nat := convert (convert n).
Definition tc_roundtrip_cases := Eval vm_compute in oracle tc_roundtrip [0; 9].
Definition res_tc_roundtrip := (tc_roundtrip, tc_roundtrip_cases).

(* Both projections of a two-field class. *)
Definition tc_count (n : nat) : nat := count n + total (A := nat).
Definition tc_count_cases := Eval vm_compute in oracle tc_count [3; 0].
Definition res_tc_count := (tc_count, tc_count_cases).

(* The same polymorphic function with three dictionaries. *)
Definition tc_size_poly_nat (l : list nat) : nat := tc_size_poly l.
Definition tc_size_poly_nat_cases := Eval vm_compute in oracle tc_size_poly_nat [[1; 2; 3]; []].
Definition res_tc_size_poly_nat := (tc_size_poly_nat, tc_size_poly_nat_cases).

Definition tc_size_poly_bool (l : list bool) : nat := tc_size_poly l.
Definition tc_size_poly_bool_cases := Eval vm_compute in oracle tc_size_poly_bool [[true; false]; [true]].
Definition res_tc_size_poly_bool := (tc_size_poly_bool, tc_size_poly_bool_cases).

Definition tc_size_poly_prod (l : list (nat * nat)) : nat := tc_size_poly l.
Definition tc_size_poly_prod_cases := Eval vm_compute in oracle tc_size_poly_prod [[(1, 2); (3, 4)]; []].
Definition res_tc_size_poly_prod := (tc_size_poly_prod, tc_size_poly_prod_cases).

(* The method as a value at a nested instance: [append] on lists of lists. *)
Definition tc_concat (l : list (list nat)) : list nat := fold_right append [] l.
Definition tc_concat_cases := Eval vm_compute in oracle tc_concat [[[1]; [2; 3]]; []; [[]; [1]]].
Definition res_tc_concat := (tc_concat, tc_concat_cases).
