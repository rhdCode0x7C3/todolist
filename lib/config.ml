open Core

type t = { data_path : Path.t option; is_dev_mode : bool }

(* Dev mode *)
(* Prepends data paths with "/tmp/" *)
let is_dev_mode =
  match Sys.getenv "COLLECTIONS_DEV" with Some "true" -> true | _ -> false

(* Data paths *)
let xdg_path =
  let open Option in
  Sys.getenv "XDG_DATA_HOME" >>= fun s ->
  Some
    (String.concat
       [
         (if is_dev_mode then "/tmp/" else ""); s; "/collections/my.collection";
       ]
    |> Path.of_string)

let fallback_path =
  let open Option in
  Sys.getenv "HOME" >>= fun s ->
  Some
    (String.concat
       [
         (if is_dev_mode then "/tmp" else "");
         s;
         "/.local/share/collections/my.collection";
       ]
    |> Path.of_string)

let data_path = Option.merge xdg_path fallback_path ~f:(fun a _ -> a)
let get = { data_path; is_dev_mode }
