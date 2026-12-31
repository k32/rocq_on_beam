(** * Regression tests for arities, wrappers and patterns

    Same shape as [edge_cases.v]: every function under test comes with
    an oracle [res_f = (f, f_cases)], where [f_cases] is computed by
    Rocq itself ([Eval vm_compute]), and the Erlang side
    ([test/theories_extraction/test/regression_tests.erl]) applies the
    extracted function to the extracted arguments.

    The oracles [todo_res_*] are known mistranslations: the function
    is extracted without any diagnostic but crashes at runtime.  Their
    tests assert the crash, so that the suite stays green while the
    bug is detected when it changes; rename them to [res_*] once the
    translation is fixed. *)

From rocq_on_beam_theories Require Import erlang.
From Stdlib Require Import List ZArith.
Import ListNotations.

Definition oracle {A B : Type} (f : A -> B) (args : list A) : list (A * B) :=
  map (fun a => (a, f a)) args.

(** ** Higher-order functions: result of a call applied further *)

(* The type has one more arrow than the body has lambdas. *)
Definition r_apply2 (g : nat -> nat -> nat) (x : nat) : nat -> nat := g x.
Definition r_apply2_cases := Eval vm_compute in oracle (uncurry (uncurry r_apply2))
  [(((fun a b => a + b), 3), 7); (((fun a b => a * b), 2), 5); (((fun a b => a - b), 10), 4)].
Definition res_r_apply2 := (r_apply2, r_apply2_cases).

Definition r_apply3 (g : nat -> nat -> nat) (x : nat) : nat -> nat := fun y => g x y + 0.
Definition r_apply3_cases := Eval vm_compute in oracle (uncurry (uncurry r_apply3))
  [(((fun a b => a + b), 3), 7); (((fun a b => a * b), 2), 5)].
Definition res_r_apply3 := (r_apply3, r_apply3_cases).

(* A top-level parameter partially applied, bound by a let, applied again. *)
Definition r_pa (g : nat -> nat -> nat) (x : nat) : nat := let h := g x in h 1 + h 2.
Definition r_pa_cases := Eval vm_compute in oracle (uncurry r_pa)
  [((fun a b => a + b), 10); ((fun a b => a * b), 3)].
Definition res_r_pa := (r_pa, r_pa_cases).

Definition r_apply (f : nat -> nat) (x : nat) : nat := f x.
Definition r_apply_cases := Eval vm_compute in oracle (uncurry r_apply)
  [((fun x => x + 3), 4); (S, 0); ((fun x => x * 2), 5)].
Definition res_r_apply := (r_apply, r_apply_cases).

(** ** Eta-contraction and composition *)

Definition r_compose (f g : nat -> nat) : nat -> nat := fun x => f (g x).
Definition r_twice (f : nat -> nat) : nat -> nat := r_compose f f.
Definition r_twice_cases := Eval vm_compute in oracle (uncurry r_twice)
  [((fun x => x + 3), 1); (S, 0); ((fun x => x * 2), 3)].
Definition res_r_twice := (r_twice, r_twice_cases).

Definition r_sh (g : nat -> nat -> nat) : nat -> nat -> nat := fun x => g x.
Definition r_sh_cases := Eval vm_compute in oracle (uncurry (uncurry r_sh))
  [(((fun a b => a + b), 3), 7); (((fun a b => a * b), 3), 7)].
Definition res_r_sh := (r_sh, r_sh_cases).

Definition r_sh2 (g : nat -> nat -> nat) (y : nat) : nat -> nat := fun x => g y x.
Definition r_sh2_cases := Eval vm_compute in oracle (uncurry (uncurry r_sh2))
  [(((fun a b => a + b), 3), 7); (((fun a b => a * b), 3), 7)].
Definition res_r_sh2 := (r_sh2, r_sh2_cases).

(* The function is selected by a [match]. *)
Definition r_d (b : bool) (x y : nat) : nat := (if b then (fun a b => a + b) else (fun a b => a - b)) x y.
Definition r_d_cases := Eval vm_compute in oracle (uncurry (uncurry r_d))
  [(((true : bool), 10), 3); ((false, 3), 10); ((true, 2), 9)].
Definition res_r_d := (r_d, r_d_cases).

(** ** Callbacks *)

(* Saturated applications of the callback parameter. *)
Definition r_tw (k : ((nat -> nat -> nat) -> nat) -> nat) : nat := k (fun g => g 1 2 + g 3 4).
Definition r_tw_cases := Eval vm_compute in oracle r_tw
  [(fun k => k (fun a b => a * 10 + b)); (fun k => k (fun a b => a + b))].
Definition res_r_tw := (r_tw, r_tw_cases).

(* The result of a saturated application of the parameter, bound by a let. *)
Definition r_tw_let (k : ((nat -> nat -> nat) -> nat) -> nat) : nat :=
  k (fun g => let h := g 1 2 in h + h).
Definition r_tw_let_cases := Eval vm_compute in oracle r_tw_let
  [(fun k => k (fun a b => a * 10 + b)); (fun k => k (fun a b => a + b))].
Definition res_r_tw_let := (r_tw_let, r_tw_let_cases).

(* Partial application of a *typed* parameter inside a callback. *)
Definition r_np (k : ((nat -> nat -> nat) -> nat) -> nat) (g : nat -> nat -> nat) : nat :=
  k (fun f => f 1 2 + g 3 4).
Definition r_np_cases := Eval vm_compute in oracle (uncurry r_np)
  [((fun k => k (fun a b => a + b)), (fun a b => a * b)); ((fun k => k (fun a b => a * b)), (fun a b => a + b))].
Definition res_r_np := (r_np, r_np_cases).

Inductive Tr := cr : (nat -> nat -> nat) -> Tr | cr0 : Tr.

Definition r_fp (t : Tr) (k : ((nat -> nat -> nat) -> nat) -> nat) : nat :=
  match t with cr g => k (fun f => g 1 2 + f 3 4) | cr0 => 0 end.
Definition r_fp_cases := Eval vm_compute in oracle (uncurry r_fp)
  [((cr (fun a b => a * b)), (fun k => k (fun a b => a + b))); (cr0, (fun k => k (fun a b => a + b)))].
Definition res_r_fp := (r_fp, r_fp_cases).

(* A callback returning a lambda. *)
Definition r_tw_lambda (k : ((nat -> nat -> nat) -> nat) -> nat) : nat :=
  k (fun g => (fun y => g y 2) 5).
Definition r_tw_lambda_cases := Eval vm_compute in oracle r_tw_lambda
  [(fun k => k (fun a b => a + b)); (fun k => k (fun a b => a * b))].
Definition res_r_tw_lambda := (r_tw_lambda, r_tw_lambda_cases).

(** *** Known mistranslations: partial application of a callback parameter

    The MiniML has no type for the parameter [g] of a callback, so
    [g 3] is translated as a saturated one-argument call, although
    [g] takes two arguments.  The checks of the plugin only see the
    shapes where the result is bound by a let, applied again or
    stored in a constructor field; here it is just passed on. *)

(* The partial application is passed to a higher-order parameter. *)
Definition r_pass (h : (nat -> nat) -> nat) (k : ((nat -> nat -> nat) -> nat) -> nat) : nat :=
  k (fun g => h (g 3)).
Definition r_pass_cases := Eval vm_compute in oracle (uncurry r_pass)
  [((fun f => f 4), (fun k => k (fun a b => a + b))); ((fun f => f 10), (fun k => k (fun a b => a * b)))].
Definition todo_res_r_pass := (r_pass, r_pass_cases).

(* The partial application is stored in a list by [List.map]. *)
Definition r_map_partial (fs : list (nat -> nat -> nat)) : nat :=
  fold_left (fun acc f => acc + f 10) (map (fun g => g 3) fs) 0.
Definition addv (a b : nat) : nat := a + b.
Definition mulv (a b : nat) : nat := a * b.
Definition r_map_partial_cases := Eval vm_compute in oracle r_map_partial
  [[addv; mulv]; [mulv]].
Definition todo_res_r_map_partial := (r_map_partial, r_map_partial_cases).

(** ** Polymorphic functions as values

    Rocq wraps a constant whose type argument is expunged when it is
    used at its polymorphic type; the wrapper is translated as a
    function of the arrow count of that type. *)

Definition lenp (A : Type) (l : list A) : nat := @length A l.
Definition id2 (A : Type) (x : A) : A := x.

Definition r_use2 (g : forall {A : Type}, list A -> nat) (l : list nat) : nat := g l.
Definition r_use2_cases := Eval vm_compute in oracle (uncurry r_use2) [(lenp, [1; 2; 3]); (lenp, [])].
Definition res_r_use2 := (r_use2, r_use2_cases).

Definition r_use3 (g : forall A : Type, list A -> nat) (l : list nat) : nat := g nat l.
Definition r_use3_cases := Eval vm_compute in oracle (uncurry r_use3)
  [((fun A l => @length A l), [1; 2; 3]); ((fun A l => @length A l + 1), [4])].
Definition res_r_use3 := (r_use3, r_use3_cases).

(* Monomorphic: the constant is partially applied by Rocq itself. *)
Definition r_use2_mono (g : list nat -> nat) (l : list nat) : nat := g l.
Definition r_use2_mono_cases := Eval vm_compute in oracle (uncurry r_use2_mono)
  [(@length nat, [1; 2; 3]); (@length nat, [])].
Definition res_r_use2_mono := (r_use2_mono, r_use2_mono_cases).

Inductive Tp := cp : (forall A : Type, list A -> nat) -> Tp | cp0 : Tp.

Definition r_poly_field (t : Tp) : nat := match t with cp g => g nat [1; 2; 3] | cp0 => 0 end.
Definition r_poly_field_cases := Eval vm_compute in oracle r_poly_field [(cp lenp); cp0].
Definition res_r_poly_field := (r_poly_field, r_poly_field_cases).

Definition r_poly_id (n : nat) : nat :=
  id2 nat n + id2 (nat -> nat) S 1 + (id2 (forall A : Type, list A -> nat) lenp) nat [4].
Definition r_poly_id_cases := Eval vm_compute in oracle r_poly_id [7; 0].
Definition res_r_poly_id := (r_poly_id, r_poly_id_cases).

(** ** Logical arguments *)

(* A function with a logical (witness) argument, passed as a value to
   a parameter whose type keeps that argument. *)
Lemma two_neq_zero : (2 : nat) <> 0.
Proof. discriminate. Qed.

Definition r_h (q : nat -> forall b, b <> 0 -> nat) (H : 2 <> 0) : nat := q 7 2 H.
Definition r_h_cases := Eval vm_compute in oracle (uncurry r_h) [(nat_div_safe, two_neq_zero)].
Definition res_r_h := (r_h, r_h_cases).

Definition r_h_direct (a b : nat) (H : b <> 0) : nat := nat_div_safe a b H.
(* The witness function called directly: the proof argument is dropped. *)
Definition r_div7 (a : nat) : nat := nat_div_safe a 2 two_neq_zero.
Definition r_div7_cases := Eval vm_compute in oracle r_div7 [7; 0; 9].
Definition res_r_div7 := (r_div7, r_div7_cases).

Definition r_k (H : True) (g : True -> nat) : nat := g H.
Definition r_fL (H : True) (x : nat) : nat := x.
Definition r_pp (n : nat) : nat := r_k I (fun _ => n) + r_fL I 5.
Definition r_pp_cases := Eval vm_compute in oracle r_pp [1; 10].
Definition res_r_pp := (r_pp, r_pp_cases).

Section S.
  Variable A : Type.
  Variable P : A -> Prop.
  Definition r_check (x : A) (H : P x) : nat := 1.
End S.

Definition r_poly_section (n : nat) : nat := r_check nat (fun _ => True) n I.
Definition r_poly_section_cases := Eval vm_compute in oracle r_poly_section [5; 0].
Definition res_r_poly_section := (r_poly_section, r_poly_section_cases).

Definition r_eqd (a b : nat) : nat := match Nat.eq_dec a b with left H => 1 | right H => 0 end.
Definition r_eqd_cases := Eval vm_compute in oracle (uncurry r_eqd) [(3, 3); (3, 4)].
Definition res_r_eqd := (r_eqd, r_eqd_cases).

(** ** Fixpoints *)

Fixpoint r_fp_fun (n : nat) : nat -> nat :=
  match n with O => fun k => k | S m => r_fp_fun m end.
Definition r_fp_fun_cases := Eval vm_compute in oracle (uncurry r_fp_fun) [(2, 7); (0, 9); (3, 1)].
Definition res_r_fp_fun := (r_fp_fun, r_fp_fun_cases).

Fixpoint r_fpr (n : nat) : nat -> nat :=
  match n with O => fun k => k | S m => fun k => r_fpr m (k + 1) end.
Definition r_fpr_cases := Eval vm_compute in oracle (uncurry r_fpr) [(3, 4); (0, 4); (2, 0)].
Definition res_r_fpr := (r_fpr, r_fpr_cases).

Fixpoint r_addk (k : nat) : nat -> nat :=
  match k with O => fun x => x | S k' => fun x => S (r_addk k' x) end.
Definition r_addk_cases := Eval vm_compute in oracle (uncurry r_addk) [(3, 4); (2, 5); (0, 7)].
Definition res_r_addk := (r_addk, r_addk_cases).

Definition r_apply_addk (f : nat -> nat) (x : nat) : nat := f x.
Definition r_apply_addk_cases := Eval vm_compute in oracle (uncurry r_apply_addk) [(r_addk 3, 4); (r_addk 2, 5)].
Definition res_r_apply_addk := (r_apply_addk, r_apply_addk_cases).

(* A local fixpoint applied on the spot. *)
Definition r_local (h : nat -> nat -> nat) (n : nat) : nat :=
  let fix go (m : nat) : nat :=
    match m with O => h 1 2 | S m' => go m' end
  in go n.
Definition r_local_cases := Eval vm_compute in oracle (uncurry r_local)
  [((fun a b => a + b), 3); ((fun a b => a * b), 0)].
Definition res_r_local := (r_local, r_local_cases).

(* The local fixpoint is returned as a value. *)
Definition r_mk (n : nat) : nat -> nat :=
  let fix go (k : nat) : nat := n + k in go.
Definition r_mk_cases := Eval vm_compute in oracle (uncurry r_mk) [(10, 7); (0, 0)].
Definition res_r_mk := (r_mk, r_mk_cases).

Fixpoint r_ev (n : nat) : bool := match n with O => true | S m => r_od m end
with r_od (n : nat) : bool := match n with O => false | S m => r_ev m end.

Definition r_apply_bool (f : nat -> bool) (n : nat) : bool := f n.
Definition r_mutual (n : nat) : nat :=
  (if r_apply_bool r_ev n then 1 else 0) + (if r_apply_bool r_od n then 10 else 0).
Definition r_mutual_cases := Eval vm_compute in oracle r_mutual [10; 7; 0; 1].
Definition res_r_mutual := (r_mutual, r_mutual_cases).

Definition r_c3 (f : nat -> nat -> nat -> nat) (x : nat) : nat -> nat -> nat := f x.
Definition r_c3_cases := Eval vm_compute in oracle (uncurry (uncurry (uncurry r_c3)))
  [((((fun a b c => a * 100 + b * 10 + c), 1), 2), 3); ((((fun a b c => a + b + c), 1), 2), 3)].
Definition res_r_c3 := (r_c3, r_c3_cases).

(* The partial application [(r_c3 f 1)] is applied afterwards. *)
Definition r_c3p (y z : nat) : nat := (r_c3 (fun a b c => a + b + c) 1) y z.
Definition r_c3p_cases := Eval vm_compute in oracle (uncurry r_c3p) [(2, 3); (0, 0)].
Definition res_r_c3p := (r_c3p, r_c3p_cases).

(** ** Patterns *)

Definition r_pred2 (n : nat) : nat := match n with O => 0 | S m => m end.
Definition r_pred2_cases := Eval vm_compute in oracle r_pred2 [5; 0; 1].
Definition res_r_pred2 := (r_pred2, r_pred2_cases).

Definition r_dd (n : nat) : nat := match n with S (S m) => m | _ => 0 end.
Definition r_dd_cases := Eval vm_compute in oracle r_dd [7; 1; 0; 2].
Definition res_r_dd := (r_dd, r_dd_cases).

(* Literal numerals in patterns: [1] is [S O], [2] is [S (S O)]. *)
Definition r_lit (n : nat) : nat := match n with 0 => 100 | 1 => 200 | 2 => 300 | _ => 400 end.
Definition r_lit_cases := Eval vm_compute in oracle r_lit [0; 1; 2; 5].
Definition res_r_lit := (r_lit, r_lit_cases).

Definition r_lit2 (n : nat) : nat := match n with S (S (S m)) => m | S (S O) => 1000 | _ => 400 end.
Definition r_lit2_cases := Eval vm_compute in oracle r_lit2 [0; 1; 2; 5; 3].
Definition res_r_lit2 := (r_lit2, r_lit2_cases).

Definition r_lit3 (l : list nat) : nat := match l with [0] => 1 | [x] => 2 + x | _ => 3 end.
Definition r_lit3_cases := Eval vm_compute in oracle r_lit3 [[0]; [7]; [0; 1]; []].
Definition res_r_lit3 := (r_lit3, r_lit3_cases).

Definition r_suml (l : list nat) : nat :=
  match l with [] => 0 | [a] => a | [a; b] => a + b | a :: _ => a end.
Definition r_suml_cases := Eval vm_compute in oracle r_suml [[]; [4]; [4; 9]; [4; 9; 1]].
Definition res_r_suml := (r_suml, r_suml_cases).

Definition r_nm (l : list (option nat)) : nat :=
  match l with
  | Some x :: rest => (match rest with Some y :: _ => x + y | _ => x end)
  | None :: _ => 100
  | [] => 0
  end.
Definition r_nm_cases := Eval vm_compute in oracle r_nm [[Some 3; Some 4]; [Some 3; None]; [None; Some 1]; []; [Some 9]].
Definition res_r_nm := (r_nm, r_nm_cases).

Definition r_cmp (a b : nat) : nat := match Nat.compare a b with Eq => 0 | Lt => 1 | Gt => 2 end.
Definition r_cmp_cases := Eval vm_compute in oracle (uncurry r_cmp) [(3, 5); (5, 3); (4, 4)].
Definition res_r_cmp := (r_cmp, r_cmp_cases).

Definition r_zsign (z : Z) : nat := match z with Z0 => 0 | Zpos _ => 1 | Zneg _ => 2 end.
Definition r_zsign_cases := Eval vm_compute in oracle r_zsign [Z.of_nat 0; Z.of_nat 5; Z.opp (Z.of_nat 5)].
Definition res_r_zsign := (r_zsign, r_zsign_cases).

(** ** Data *)

Definition r_opt (o : option nat) : nat := match o with Some x => x | None => 0 end.
Definition r_opt_cases := Eval vm_compute in oracle r_opt [Some 3; None].
Definition res_r_opt := (r_opt, r_opt_cases).

Definition r_pr (p : nat * nat) : nat := match p with (a, b) => a * 10 + b end.
Definition r_pr_cases := Eval vm_compute in oracle r_pr [(4, 7); (0, 0)].
Definition res_r_pr := (r_pr, r_pr_cases).

Inductive S2 := inl : nat -> S2 | inr : bool -> S2.
Definition r_s (x : S2) : nat := match x with inl n => n | inr b => if b then 100 else 200 end.
Definition r_s_cases := Eval vm_compute in oracle r_s [inl 4; inr true; inr false].
Definition res_r_s := (r_s, r_s_cases).

Definition r_P (n : nat) : Prop := n = 3.
Definition r_sg (x : {n : nat | r_P n}) : nat := proj1_sig x.
Definition r_sg_cases := Eval vm_compute in oracle r_sg [(exist _ 3 eq_refl)].
Definition res_r_sg := (r_sg, r_sg_cases).

Record R := mkR { f : nat -> nat; n : nat }.
Definition r_use (r : R) : nat := f r 1 + f r (n r).
Definition r_use_cases := Eval vm_compute in oracle r_use [(mkR (fun x => x * 3) 7); (mkR S 0)].
Definition res_r_use := (r_use, r_use_cases).

Record Rr := mkRr { rn : nat; rh : rn = rn }.
Definition r_recprop (r : Rr) : nat := rn r + (match r with mkRr n _ => n end).
Definition r_recprop_cases := Eval vm_compute in oracle r_recprop [(mkRr 5 eq_refl)].
Definition res_r_recprop := (r_recprop, r_recprop_cases).

Inductive rtree := leaf : nat -> rtree | node : rforest -> rtree
with rforest := fnil | fcons : rtree -> rforest -> rforest.
Fixpoint r_sumt (t : rtree) : nat := match t with leaf n => n | node f => r_sumf f end
with r_sumf (f : rforest) : nat := match f with fnil => 0 | fcons t f' => r_sumt t + r_sumf f' end.
Definition r_sumt_cases := Eval vm_compute in oracle r_sumt
  [(node (fcons (leaf 1) (fcons (leaf 2) (fcons (node fnil) fnil)))); leaf 7].
Definition res_r_sumt := (r_sumt, r_sumt_cases).
Definition r_sumf_cases := Eval vm_compute in oracle r_sumf [fnil; fcons (leaf 3) fnil].
Definition res_r_sumf := (r_sumf, r_sumf_cases).

Definition r_mf (b : bool) : option (nat -> nat) := if b then Some (fun x => x + 1) else None.
Definition r_pick (b : bool) : nat := match r_mf b with None => 0 | Some f => f 1 end.
Definition r_pick_cases := Eval vm_compute in oracle r_pick [true; false].
Definition res_r_pick := (r_pick, r_pick_cases).

(** ** Standard library *)

Definition r_bo (a b : bool) : bool := (a && b) || (a && negb b) || negb (a || b).
Definition r_bo_cases := Eval vm_compute in oracle (uncurry r_bo)
  [((true : bool), true); (true, false); (false, false); (false, true)].
Definition res_r_bo := (r_bo, r_bo_cases).

Definition r_std_hof (l : list nat) : nat :=
  List.fold_left Nat.add l 0 + List.fold_left Nat.add (List.map (fun x => x * 2) l) 0
  + List.fold_right Nat.add 0 l + List.length (List.filter (fun x => Nat.eqb x 2) l)
  + (match List.nth_error l 1 with Some x => x | None => 0 end)
  + List.length (List.concat [[1; 2]; [3]; [4; 5]])
  + (match List.rev [1; 2; 3] with [3; 2; 1] => 100 | _ => 0 end).
Definition r_std_hof_cases := Eval vm_compute in oracle r_std_hof [[1; 2; 3]; []; [5]].
Definition res_r_std_hof := (r_std_hof, r_std_hof_cases).

Definition r_nat_std (n : nat) : nat :=
  Nat.iter 3 S 0 + Nat.pred n + Nat.double 3 + Nat.pow 2 3 + Nat.log2 8 + Nat.max 3 n + Nat.min 3 n.
Definition r_nat_std_cases := Eval vm_compute in oracle r_nat_std [4; 9; 3].
Definition res_r_nat_std := (r_nat_std, r_nat_std_cases).

Definition r_sumto (n : nat) : nat := nat_rect (fun _ => nat) 0 (fun k ih => S k + ih) n.
Definition r_sumto_cases := Eval vm_compute in oracle r_sumto [4; 0; 10].
Definition res_r_sumto := (r_sumto, r_sumto_cases).

Definition r_len (l : list nat) : nat := @list_rect nat (fun _ => nat) 0 (fun x l' ih => S ih) l.
Definition r_len_cases := Eval vm_compute in oracle r_len [[1; 2; 3]; []; [5]].
Definition res_r_len := (r_len, r_len_cases).

(** ** Z *)

Definition r_zf (a b : Z) : Z := (a * b + Z.of_nat 3) / Z.of_nat 2 - a mod b.
Definition r_zf_cases := Eval vm_compute in oracle (uncurry r_zf)
  [(Z.opp (Z.of_nat 17), Z.of_nat 5); (Z.of_nat 100, Z.opp (Z.of_nat 7))].
Definition res_r_zf := (r_zf, r_zf_cases).

Definition r_zg (z : Z) : Z :=
  Z.max (Z.min z (Z.of_nat 5)) (Z.abs z) + Z.of_nat 3 + Z.of_nat (Z.to_nat z)
  + (if Z.ltb z (Z.of_nat 0) then 10 else 20)
  + (match Z.compare z (Z.of_nat 5) with Eq => 100 | Lt => 200 | Gt => 300 end).
Definition r_zg_cases := Eval vm_compute in oracle r_zg [Z.of_nat 0; Z.opp (Z.of_nat 3); Z.of_nat 5; Z.of_nat 9].
Definition res_r_zg := (r_zg, r_zg_cases).

Definition r_zfold (l : list Z) : Z := List.fold_left Z.add l (Z.of_nat 0).
Definition r_zfold_cases := Eval vm_compute in oracle r_zfold
  (List.map (List.map Z.of_nat) [[1; 2; 3]; []; [5]]).
Definition res_r_zfold := (r_zfold, r_zfold_cases).

Definition r_ztwice (z : Z) : Z := match z with Z0 => Z.of_nat 0 | Zpos p => z + z | Zneg p => z * Z.of_nat 2 end.
Definition r_ztwice_cases := Eval vm_compute in oracle r_ztwice [Z.of_nat 3; Z.opp (Z.of_nat 5); Z.of_nat 0].
Definition res_r_ztwice := (r_ztwice, r_ztwice_cases).

(** ** Names *)

Definition r_cap (eta w : nat) : nat := let eta := eta + 1 in let w := (fun w => w * 2) eta in w + w.
Definition r_cap_cases := Eval vm_compute in oracle (uncurry r_cap) [(3, 4); (0, 0)].
Definition res_r_cap := (r_cap, r_cap_cases).

Definition r_ls (a : nat) : nat :=
  let x := a + 1 in
  let f := fun x => x * 2 in
  let x := f x in
  x + a.
Definition r_ls_cases := Eval vm_compute in oracle r_ls [3; 0].
Definition res_r_ls := (r_ls, r_ls_cases).
