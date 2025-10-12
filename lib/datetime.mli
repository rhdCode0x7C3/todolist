open Base

type t = Core_unix.tm [@@deriving sexp]

val to_float : t -> float
val of_float : float -> t
val now : unit -> t
val compare : t -> t -> int
val equal : t -> t -> bool
val pp : Stdlib.Format.formatter -> t -> unit
