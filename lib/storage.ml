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

let error_to_string = function
  | Load _ -> "Failed to load."
  | Save _ -> "Failed to save"

let load ?(path = Config.get.data_path) () =
  let open Result in
  let open Result.Let_syntax in
  match path with
  | Some p ->
      let%bind p =
        Path.is_valid p |> map_error ~f:(fun e -> Load (PathError e))
      in
      let%bind c =
        Collection.read p |> map_error ~f:(fun e -> Load (CollectionError e))
      in
      Ok (c, p)
  | None -> Error (Load Other)

let save t =
  let open Result in
  let open Result.Let_syntax in
  let c, p = t in
  let%bind res =
    Collection.write p c |> map_error ~f:(fun e -> Save (CollectionError e))
  in
  Ok res
