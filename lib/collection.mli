open Base

type t
(** A collection of items. *)

val read : string -> t
(** Read the full collection of items from a file. *)

val write : string -> t -> unit
(** Write the full collection to a file. *)

(* val to_strings : t -> string list *)
(** Convert the items to a list of formatted strings. *)

val add : Item.t -> t -> t
