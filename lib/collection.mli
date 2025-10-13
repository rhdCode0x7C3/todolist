open Base

type t = Item.t list
(** A collection of items. *)

(* API *)
val read : Path.t -> (t,  string) Result.t
(** Read the full collection of items from a file. *)

val write : Path.t -> t -> unit
(** Write the full collection to a file. *)

val add : Item.t -> t -> t
(** Prepends a new item to the collection. *)
