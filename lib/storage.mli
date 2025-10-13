type t = Collection.t * Path.t

val load : unit -> t
val save : t -> unit
