open Core

type t = Collection.t * Path.t

type load_error =
  | PathError of Path.error
  | CollectionError of Collection.error
  | Other

type save_error =
  | PathError of Path.error
  | CollectionError of Collection.error

type error = Load of load_error | Save of save_error

val error_to_string : error -> string


val load : ?path:Path.t option -> unit -> ( t, error) Result.t

val save : t -> (unit, error) Result.t
