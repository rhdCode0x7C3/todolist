type status =
  | Todo
  | Done of float
  | Cancelled of float  (** The status of the item. *)

type t = { uuid : string; text : string; status : status; date_created : float }
[@@deriving sexp]
(** The item type. *)

val create : string -> t
(** Create a new todolist item. *)

val complete : t -> t
(** Change the status of an item to `Done`. *)

val cancel : t -> t
(** Change the status of an item to `Cancelled`. *)

val to_string : t -> string
(** Returns a formatted string showing the item status and text. *)
