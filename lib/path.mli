open Core

type t [@@deriving sexp]
(** The path type *)

(* Errors *)
type error =
  [ `Write_permissions of t
  | `Read_permissions of t
  | `Non_existent of t
  | `Root
  | `Well_formed of t ]

val error_to_string : [< error ] -> string

(* Test & debug *)
val pp : Formatter.t -> t -> unit

(* Conversion *)
val to_string : t -> string
val of_string : string -> t

val is_valid :
  t ->
  ( t,
    [> `Read_permissions of t
    | `Root
    | `Well_formed of t
    | `Write_permissions of t ] )
  Result.t
(** returns Ok t under the following conditions: Path exists and the user has
    read & write permissions. Path does not exist, but the user has read and
    write permissions to the closest existing ancestor. This gives high
    confidence that, if a non-existent path is supplied, a successful write will
    be possible when the program exits.*)
