Require Import erlang.

(* Opaque type for handle_call From parameter *)
Class FromT {from_t : Set} :=
  {}.

(* Type signature of the gen server *)
Class GenServerT :=
  { init_arg_t : Set;
    state_t : Set;
    exit_reason_t : Set;

    call_t : Set;
    cast_t : Set;
    info_t : Set;

    reply_t : call_t -> Set;
  }.

Inductive init_res `{GenServerT} :=
| i_ok : state_t -> init_res
| i_stop : exit_reason_t -> init_res
| i_ignore.

Extract Inductive init_res => "term()" ["ok" "stop" "ignore"].

Inductive handle_cast_res `{GenServerT} :=
| cst_noreply : state_t -> handle_cast_res
| cst_stop : exit_reason_t -> state_t -> handle_cast_res.

Extract Inductive handle_cast_res => "term()" ["noreply" "stop"].

Inductive call_res `{GenServerT} (call : call_t) :=
| c_reply : reply_t call -> state_t -> call_res call
| c_stop_reply : exit_reason_t -> reply_t call -> state_t -> call_res call.

Extract Inductive call_res => "term()" ["reply" "stop"].

Inductive info_res `{GenServerT} :=
| inf_noreply : state_t -> info_res
| inf_stop : exit_reason_t -> state_t -> info_res.

Extract Inductive info_res => "term()" ["noreply" "stop"].

Module Type gen_server.
  Parameter t : GenServerT.

  Parameter init : @init_arg_t t -> @init_res t.

  Parameter handle_cast : @cast_t t -> @state_t t -> @handle_cast_res t.

  Parameter handle_call : forall `{FromT} (call : @call_t t), from_t -> @state_t t -> @call_res t call.

  Parameter handle_info : @info_t t -> @state_t t -> @info_res t.
End gen_server.

Inductive timeout_t : Set := timeout (n : nat) | infinity.

(* This weird type serves two purposes:
   1. False makes it impossible to construct in Rocq,
      since gen_server implementation doesn't exist in its universe (yet)
   2. Inductive wrapper places it in the Set universe,
      so it doesn't get optimized out,
      and makes it type-checkable.
 *)
Inductive ServerRef : Set := ServerRef_ : Env -> ServerRef.

Definition start_link `{GenServerT} {env : Env} (_ : init_arg_t) : ServerRef :=
  match env with end.

Extract Constant start_link => "gen_server:start_link/2".

(* Placeholder shims for cenative translation. *)
Definition call `{T : GenServerT} (server : ServerRef) (call : call_t) (timeout : timeout_t) : reply_t call :=
  match server with
    ServerRef_ f => match f with end
  end.

Extract Constant call => "gen_server:call/3".
Extraction Implicit call [T].

Definition cast `{T : GenServerT} (server : ServerRef) (cast : cast_t) : unit :=
  match server with
    ServerRef_ f => match f with end
  end.

Extract Constant cast => "gen_server:cast/2".
Extraction Implicit cast [T].

Section invariant_helpers.
  Context `{GS : GenServerT} (prop : state_t -> Prop).

  Definition init_valid_t (f : init_arg_t -> init_res) : Prop :=
    forall arg,
      match f arg with
      | i_ok s' => prop s'
      | _ => True
      end.

  Definition handle_cast_valid_t (f : cast_t -> state_t -> handle_cast_res) : Prop :=
    forall cast s,
      prop s ->
      match f cast s with
      | cst_noreply s' => prop s'
      | cst_stop _ s' => prop s'
      end.

  Definition handle_call_valid_t `{FromT} (f : forall (call : call_t), from_t -> state_t -> call_res call) : Prop :=
    forall call from s,
      prop s ->
      match f call from s with
      | c_reply _ _ s' => prop s'
      | c_stop_reply _ _ _ s' => prop s'
      end.

  Definition handle_info_valid_t (f : info_t -> state_t -> info_res) : Prop :=
    forall inf s,
      prop s ->
      match f inf s with
      | inf_noreply s' => prop s'
      | inf_stop _ s' => prop s'
      end.
End invariant_helpers.

Module Type gen_server_invariant (m : gen_server).
  Import m.

  Parameter prop : (@state_t t -> Prop).

  Parameter init_valid : init_valid_t prop m.init.

  Parameter handle_cast_valid : handle_cast_valid_t prop m.handle_cast.

  Parameter handle_call_valid : forall `{HF : FromT}, handle_call_valid_t prop m.handle_call.

  Parameter handle_info_valid : handle_info_valid_t prop m.handle_info.
End gen_server_invariant.
