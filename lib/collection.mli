open Core

type t = Item.t list
(** A collection of items. *)

(* Errors *)
type error = [ `Parser of Path.t | `Sexp of Path.t | `In_channel of Path.t ]

val error_to_string : [<error] -> string

(* API *)

val read : Path.t ->
( t,
  [> `In_channel of Path.t
  | `Parser of Path.t
  | `Sexp of Path.t ] )
Result.t
(** Read the full collection of items from a file. *)

val write : Path.t -> t -> unit
(** Write the full collection to a file. *)

val add : Item.t -> t -> t
(** Prepends a new item to the collection. *)
