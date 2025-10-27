open Core

type t = Collection.t * Path.t
type error = [ `Load | `Save of Path.t ]

let error_to_string = function
  | `Load -> "Failed to load."
  | `Save p -> Printf.sprintf "Failed to save %s" (Path.to_string p)

let load ?(path = Config.get.data_path) () =
  let open Result in
  match path with
  | Some path ->
      let collection = Path.is_valid path >>= Collection.read in
      let col_path = map collection ~f:(fun c -> (c, path)) in
      col_path
  | None -> Error `Load

let save t =
  let c, p = t in
  Collection.write p c
