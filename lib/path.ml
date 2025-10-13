open Base

type t = string

let fallback_path : t option =
  match Sys.getenv "HOME" with
  | Some s -> Some (String.concat [ s; "/.local/share/collections/collection" ])
  | None -> failwith "Failed to get process environment."

let xdg_path : t option =
  match Sys.getenv "XDG_DATA_HOME" with
  | Some s -> Some (String.concat [ s; "/collections/collection" ])
  | None -> None

let paths () = List.filter_opt [ xdg_path; fallback_path ]
let to_string t = t
