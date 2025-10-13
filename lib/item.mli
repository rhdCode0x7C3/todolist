open Base

type t = {
  uuid : Uuid.t;
  text : string;
  status : Status.t;
}
[@@deriving sexp]
(** The item type. *)

val create : ?now:(unit -> Datetime.t) -> string -> t
(** Create a new todolist item. *)

val complete : ?now:(unit -> Datetime.t) -> t -> t
(** Change the status of an item to `Done`. *)

val cancel : ?now:(unit -> Datetime.t) -> t -> t
(** Change the status of an item to `Cancelled`. *)

val pp : Formatter.t -> t -> unit
(** Pretty printer for testing. *)

val equal : t -> t -> bool
(** Equality check for testing. This checks for structural equality - all record
    fields must match for this to return true. *)
