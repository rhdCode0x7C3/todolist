open Core

type t = Collection.t * Path.t

let load path =
  match path with
  | Some p -> (
      match Path.is_valid p with
      | Ok p -> (
          match Collection.read p with
          | Ok col -> (col, p)
          | Error _ ->
              failwith
                (Printf.sprintf "Failed to read the file at %s"
                   (Path.to_string p)))
      | Error _ ->
          failwith
            (Printf.sprintf "Failed to validate the path %s" (Path.to_string p))
      )
  | None -> failwith "No data path"

(* let load () = *)
(*   let paths = Path.paths () in *)
(*   try_load paths *)

let save t =
  let c, p = t in
  Collection.write p c
