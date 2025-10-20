type error = [ `Display ]

val collection : Collection.t -> (unit, [> error]) Result.t

