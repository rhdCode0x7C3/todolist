open Core

type t = Collection.t * Path.t
type error = [ `Load | `Save of Path.t ]

val error_to_string : [< `Load | `Save of Path.t ] -> string


val load : ?path:Path.t option ->
unit ->
( Collection.t * Path.t,
  [> `In_channel of Path.t
  | `Load
  | `Parser of Path.t
  | `Read_permissions of Path.t
  | `Root
  | `Sexp of Path.t
  | `Well_formed of Path.t
  | `Write_permissions of Path.t ] )
Result.t

val save : t -> unit
