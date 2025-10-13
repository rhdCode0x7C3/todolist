open Base

type t [@@deriving sexp]

(* Test & debug *)
val compare : t -> t -> int
val equal : t -> t -> bool
val pp : Formatter.t -> t -> unit

(* API *)
val gen : unit -> t
(** Generate a new UUID *)

val to_string : t -> string
val of_string : string -> t
