open Core

type t [@@deriving sexp]
(** The path type *)

(* Test & debug *)
val pp : Formatter.t -> t -> unit

(* Conversion *)
val to_string : t -> string
val of_string : string -> t

type validate_error =
  | Write_permissions
  | Read_permissions
  | Root
  | Well_formed

val is_valid : t -> (t, validate_error) Result.t
(** returns Ok t under the following conditions: Path exists and the user has read & write permissions. Path does not exist, but the user has read and write permissions to the closest existent ancestor. This gives high confidence that, if a non-existent path is supplied, a successful write will be possible when the program exits.*)
