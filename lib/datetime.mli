open Base

type t

val now : unit -> t
val year : t -> int
val month : t -> int
val mday : t -> int
val formatted_date : t -> string
