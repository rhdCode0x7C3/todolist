type t = Collection.t * Path.t

let rec try_load (paths : Path.t list) =
  match paths with
  | [] -> failwith "Failed to get path."
  | h :: t -> (
      match Collection.read h with
      | Ok col -> (col, h)
      | Error Parse_error | Error Permission_denied -> try_load t)

let load () =
  let paths = Path.paths () in
  try_load paths

let save t =
  let c, p = t in
  Collection.write p c
