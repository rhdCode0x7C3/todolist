type t
(** A collection of items. *)

val read : fn:string -> t
(** Read the full collection of items. *)

val write : fn:string -> t -> unit
(** Write the full collection to an output channel. *)

val to_strings : t -> string list
(** Convert the items to a list of formatted strings. *)
