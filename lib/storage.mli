type t = Collection.t * Path.t

val load : Path.t option -> t
val save : t -> unit
