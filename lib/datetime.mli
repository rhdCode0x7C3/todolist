open Base

type t [@@deriving sexp]

val to_float : t -> float
val of_float : float -> t
val now : unit -> t
val year : t -> int
val month : t -> int
val mday : t -> int
val format_date : ?long:bool -> t -> string
val compare : t -> t -> int
val equal : t -> t -> bool
val pp : Stdlib.Format.formatter -> t -> unit
