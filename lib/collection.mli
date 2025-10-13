open Base

type t = Item.t list
(** A collection of items. *)

(* API *)
val read : string -> t
(** Read the full collection of items from a file. *)

val write : string -> t -> unit
(** Write the full collection to a file. *)

val add : Item.t -> t -> t
(** Prepends a new item to the collection. *)
