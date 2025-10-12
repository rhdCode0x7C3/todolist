open Base

type status =
  | Todo
  | Done of Datetime.t
  | Cancelled of Datetime.t  (** The status of the item. *)

type t = {
  uuid : Uuid.t;
  text : string;
  status : status;
  date_created : Datetime.t;
}
[@@deriving sexp]
(** The item type. *)

val create : ?now:(unit -> Datetime.t) -> string -> t
(** Create a new todolist item. *)

val complete : t -> t
(** Change the status of an item to `Done`. *)

val cancel : t -> t
(** Change the status of an item to `Cancelled`. *)

val to_string : t -> string
(** Returns a formatted string showing the item status and text. *)

val pp : Formatter.t -> t -> unit
(** Pretty printer for testing. *)

val equal : t -> t -> bool
(** Equality check for testing. This checks for structural equality - all record
    fields must match for this to return true. *)
