(** * Finite map with [Z] keys

    [FMapAVL.Make Z_OT]: the AVL map of the standard library over
    integer keys ordered by [Z.compare].  Its height is a [Z] ([Make] is [IntMake (Z_as_Int)]),
    so nothing recurses over [positive]; the keys compare through
    [Z.compare].

    Same shape as [edge_cases.v] and [regression.v]: every operation
    comes with an oracle [res_f = (f, f_cases)], the cases computed by
    Rocq itself, applied by the extracted function on the Erlang side
    ([test/theories_extraction/test/fmap_tests.erl]).  The maps are
    built by [fm_of_list], later bindings win.  The operations that
    return a map are observed through [elements], in the order of the
    keys. *)

From rocq_on_beam_theories Require Import erlang.
From Stdlib Require Import List ZArith FMapAVL OrderedType.
Import ListNotations.
Open Scope Z_scope.

Definition oracle {A B : Type} (f : A -> B) (args : list A) : list (A * B) :=
  map (fun a => (a, f a)) args.

(** The ordered type of [Z] keys, by [Z.compare]: declared here rather
    than taken from [OrderedTypeEx], whose other instances would be
    extracted as well. *)

Module Z_OT.
  Definition t := Z.
  Definition eq := @eq Z.
  Definition lt := Z.lt.

  Theorem eq_refl : forall x : t, eq x x.
  Proof. intros; reflexivity. Qed.
  Theorem eq_sym : forall x y : t, eq x y -> eq y x.
  Proof. intros x y H; unfold eq in H; subst; reflexivity. Qed.
  Theorem eq_trans : forall x y z : t, eq x y -> eq y z -> eq x z.
  Proof. intros x y z H1 H2; unfold eq in *; subst; reflexivity. Qed.
  Theorem lt_trans : forall x y z : t, lt x y -> lt y z -> lt x z.
  Proof. intros x y z H1 H2; unfold lt in *; exact (Z.lt_trans _ _ _ H1 H2). Qed.
  Theorem lt_not_eq : forall x y : t, lt x y -> ~ eq x y.
  Proof. intros x y H Heq; unfold eq, lt in *; rewrite Heq in H; exact (Z.lt_irrefl _ H). Qed.

  Definition compare : forall x y : t, Compare lt eq x y.
  Proof.
    intros x y; unfold lt, eq.
    destruct (Z.compare x y) eqn:E.
    - apply EQ. exact (proj1 (Z.compare_eq_iff _ _) E).
    - apply LT. exact (proj1 (Z.compare_lt_iff _ _) E).
    - apply GT. exact (proj1 (Z.compare_gt_iff _ _) E).
  Defined.

  Definition eq_dec : forall x y : t, {eq x y} + {~ eq x y} := Z.eq_dec.
End Z_OT.

Module ZM := FMapAVL.Make Z_OT.

(** ** Builders *)

Definition fm_of_list (l : list (Z * Z)) : ZM.t Z :=
  fold_left (fun m p => ZM.add (fst p) (snd p) m) l (ZM.empty Z).

Definition m0 : ZM.t Z := fm_of_list [].
Definition m1 : ZM.t Z := fm_of_list [(1, 10); (-3, 20); (7, 30); (0, 5)].
Definition m2 : ZM.t Z := fm_of_list [(1, 11); (-3, 20); (2, 2); (7, 30)].
Definition m3 : ZM.t Z := fm_of_list [(1, 1); (1, 2); (-1, 3); (1, 3)].
Definition maps : list (ZM.t Z) := [m0; m1; m2; m3].

Definition fm_of_list_obs (l : list (Z * Z)) : list (Z * Z) := ZM.elements (fm_of_list l).
Definition fm_of_list_cases := Eval vm_compute in oracle fm_of_list_obs
  [[(1, 10); (-3, 20)]; []; [(1, 1); (1, 2); (-1, 3); (1, 3)]; [(-7, 0); (7, 0); (0, -7)]].
Definition res_fm_of_list := (fm_of_list_obs, fm_of_list_cases).

(** ** Emptiness, cardinal, elements *)

Definition fm_empty (n : nat) : bool * nat * list (Z * Z) :=
  (ZM.is_empty (ZM.empty Z), ZM.cardinal (ZM.empty Z), ZM.elements (ZM.empty Z)).
Definition fm_empty_cases := Eval vm_compute in oracle fm_empty [(0%nat); (3%nat)].
Definition res_fm_empty := (fm_empty, fm_empty_cases).

Definition fm_is_empty (m : ZM.t Z) : bool := ZM.is_empty m.
Definition fm_is_empty_cases := Eval vm_compute in oracle fm_is_empty maps.
Definition res_fm_is_empty := (fm_is_empty, fm_is_empty_cases).

Definition fm_cardinal (m : ZM.t Z) : nat := ZM.cardinal m.
Definition fm_cardinal_cases := Eval vm_compute in oracle fm_cardinal maps.
Definition res_fm_cardinal := (fm_cardinal, fm_cardinal_cases).

Definition fm_elements (m : ZM.t Z) : list (Z * Z) := ZM.elements m.
Definition fm_elements_cases := Eval vm_compute in oracle fm_elements maps.
Definition res_fm_elements := (fm_elements, fm_elements_cases).

(** ** Membership and lookup *)

Definition fm_mem (k : Z) (m : ZM.t Z) : bool := ZM.mem k m.
Definition fm_mem_cases := Eval vm_compute in oracle (uncurry fm_mem)
  [(1, m1); (5, m1); (-3, m1); (0, m0); (7, m2); (0, m1); (-3, m0)].
Definition res_fm_mem := (fm_mem, fm_mem_cases).

Definition fm_find (k : Z) (m : ZM.t Z) : option Z := ZM.find k m.
Definition fm_find_cases := Eval vm_compute in oracle (uncurry fm_find)
  [(1, m1); (5, m1); (-3, m1); (0, m0); (7, m2); (0, m1); (-3, m0); (1, m3)].
Definition res_fm_find := (fm_find, fm_find_cases).

(** ** Insertion and removal *)

Definition fm_add (k : Z) (v : Z) (m : ZM.t Z) : list (Z * Z) := ZM.elements (ZM.add k v m).
Definition fm_add_cases := Eval vm_compute in oracle (uncurry (uncurry fm_add))
  [(((1, 99), m1)); ((5, 50), m1); ((-3, 7), m0); ((0, 0), m3); ((8, -8), m2); ((1, -1), m0)].
Definition res_fm_add := (fm_add, fm_add_cases).

Definition fm_remove (k : Z) (m : ZM.t Z) : list (Z * Z) := ZM.elements (ZM.remove k m).
Definition fm_remove_cases := Eval vm_compute in oracle (uncurry fm_remove)
  [(1, m1); (5, m1); (-3, m2); (0, m0); (7, m2); (-1, m3)].
Definition res_fm_remove := (fm_remove, fm_remove_cases).

(** ** Mapping *)

Definition fm_map (m : ZM.t Z) : list (Z * Z) := ZM.elements (ZM.map (fun v => v * 2) m).
Definition fm_map_cases := Eval vm_compute in oracle fm_map maps.
Definition res_fm_map := (fm_map, fm_map_cases).

Definition fm_mapi (m : ZM.t Z) : list (Z * Z) := ZM.elements (ZM.mapi (fun k v => k + v) m).
Definition fm_mapi_cases := Eval vm_compute in oracle fm_mapi maps.
Definition res_fm_mapi := (fm_mapi, fm_mapi_cases).

(* [map2] merges two maps: its function sees the bindings of both
   maps, [None] where a key is missing, and drops a key by returning
   [None]. *)
Definition fm_map2 (a b : ZM.t Z) : list (Z * Z) :=
  ZM.elements (ZM.map2 (fun x y => match x, y with
                                   | Some x, Some y => Some (x + y)
                                   | _, _ => None
                                   end) a b).
Definition fm_map2_cases := Eval vm_compute in oracle (uncurry fm_map2)
  [(m1, m2); (m1, m0); (m0, m1); (m2, m2); (m1, m3)].
Definition res_fm_map2 := (fm_map2, fm_map2_cases).

Definition fm_map2_drop (a b : ZM.t Z) : list (Z * Z) :=
  ZM.elements (ZM.map2 (fun x y => match x, y with
                                   | Some x, Some y => if Z.eqb x y then None else Some (x - y)
                                   | _, _ => None
                                   end) a b).
Definition fm_map2_drop_cases := Eval vm_compute in oracle (uncurry fm_map2_drop)
  [(m1, m2); (m1, m0); (m2, m2); (m1, m3)].
Definition res_fm_map2_drop := (fm_map2_drop, fm_map2_drop_cases).

(* A union: the sum where both maps bind the key. *)
Definition fm_map2_union (a b : ZM.t Z) : list (Z * Z) :=
  ZM.elements (ZM.map2 (fun x y => match x, y with
                                   | Some x, Some y => Some (x + y)
                                   | Some x, None => Some x
                                   | None, Some y => Some y
                                   | None, None => None
                                   end) a b).
Definition fm_map2_union_cases := Eval vm_compute in oracle (uncurry fm_map2_union)
  [(m1, m2); (m1, m0); (m0, m1); (m2, m2)].
Definition res_fm_map2_union := (fm_map2_union, fm_map2_union_cases).

(** ** Folding and comparison *)

(* [fold f m a] visits the keys in increasing order, [a] first. *)
Definition fm_fold (m : ZM.t Z) : list (Z * Z) :=
  ZM.fold (fun k v acc => (k, v) :: acc) m [].
Definition fm_fold_cases := Eval vm_compute in oracle fm_fold maps.
Definition res_fm_fold := (fm_fold, fm_fold_cases).

Definition fm_fold_sum (m : ZM.t Z) : Z := ZM.fold (fun k v acc => acc + k * v) m 0.
Definition fm_fold_sum_cases := Eval vm_compute in oracle fm_fold_sum maps.
Definition res_fm_fold_sum := (fm_fold_sum, fm_fold_sum_cases).

Definition fm_equal (a b : ZM.t Z) : bool := ZM.equal (fun x y => Z.eqb x y) a b.
Definition fm_equal_cases := Eval vm_compute in oracle (uncurry fm_equal)
  [(m1, m1); (m1, m2); (m0, m0); (m2, m2); (m0, m3); (m3, m3)].
Definition res_fm_equal := (fm_equal, fm_equal_cases).

(* Values equal modulo 10. *)
Definition fm_equal_mod (a b : ZM.t Z) : bool :=
  ZM.equal (fun x y => Z.eqb (x mod 10) (y mod 10)) a b.
Definition fm_equal_mod_cases := Eval vm_compute in oracle (uncurry fm_equal_mod)
  [(m1, m1); (fm_of_list [(1, 10)], fm_of_list [(1, 20)]); (fm_of_list [(1, 10)], fm_of_list [(1, 21)]); (m0, m0)].
Definition res_fm_equal_mod := (fm_equal_mod, fm_equal_mod_cases).
