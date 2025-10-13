open Base

type t = Core_unix.tm [@@deriving sexp]

(* Debug & test *)
val compare : t -> t -> int
val equal : t -> t -> bool
val pp : Stdlib.Format.formatter -> t -> unit

(* API *)
val now : unit -> t
(** Returns the current time *)
