open Core

type t = Collection.t * Path.t
type error = [ `Load | `Save ]


val load : ?path:Path.t option ->
unit ->
( Collection.t * Path.t,
  [> `In_channel
  | `Load
  | `Parser
  | `Read_permissions of Path.t
  | `Root
  | `Sexp
  | `Well_formed of Path.t
  | `Write_permissions of Path.t ] )
Result.t

val save : t -> unit
