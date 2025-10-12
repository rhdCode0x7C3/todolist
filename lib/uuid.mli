open Base

type t [@@deriving sexp]

val of_string : string -> t
val to_string : t -> string
val compare : t -> t -> int
val eq : t -> t -> bool
val gen : unit -> t
