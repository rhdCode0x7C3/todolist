open Core

type t = Collection.t * Path.t
type error = [ `Load | `Save ]

let load ?(path = Config.get.data_path) () =
  let open Result in
  match path with
  | Some path ->
      let collection = Path.is_valid path >>= Collection.read in
      let col_path_tuple = map collection ~f:(fun c -> (c, path)) in
      col_path_tuple
      (* map (Path.is_valid path >>= Collection.read) ~f:(fun c -> (c, path)) *)
  | None -> Error `Load

let save t =
  let c, p = t in
  Collection.write p c
