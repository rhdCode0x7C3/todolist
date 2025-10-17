open Core

type t = Item.t list
(** A collection of items. *)

type read_error = Parse_error | Permission_denied

(* API *)
val read : Path.t -> (t,  read_error) Result.t
(** Read the full collection of items from a file. *)

val write : Path.t -> t -> unit
(** Write the full collection to a file. *)

val add : Item.t -> t -> t
(** Prepends a new item to the collection. *)
