open Core

type t = Item.t list
(** A collection of items. *)

(* Errors *)
type error = [ `Parser | `Sexp | `In_channel ]

(* API *)

val read : Path.t -> (t, [> `In_channel | `Parser | `Sexp ]) Result.t
(** Read the full collection of items from a file. *)

val write : Path.t -> t -> unit
(** Write the full collection to a file. *)

val add : Item.t -> t -> t
(** Prepends a new item to the collection. *)
