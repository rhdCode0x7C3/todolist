open Core

type t = Collection.t * Path.t
type error = [ `Load | `Save ]


val load : Path.t option -> ( Collection.t * Path.t, [> error ] ) Result.t

val save : t -> unit
