open Core

type t = string [@@deriving sexp, compare]

(* Test & debug *)
let pp fmt t = Sexp.pp_hum fmt (sexp_of_t t)

(* Conversion *)
let to_string t = t
let of_string t = t

let xdg_path : t option =
  match Sys.getenv "XDG_DATA_HOME" with
  | Some s -> Some (String.concat [ s; "/collections/" ])
  | None -> None

let fallback_path : t option =
  match Sys.getenv "HOME" with
  | Some s -> Some (String.concat [ s; "/.local/share/collections/" ])
  | None -> failwith "Failed to get process environment."

type validation_error = Permissions | Infinite_recursion
type path_validation = (t, validation_error) Result.t

let rec validate t =
  let open Core_unix in
  let t =
    match Sys.getenv "COLLECTIONS_DEV" with
    | Some "true" -> String.concat [ "/tmp/collections"; t ]
    | _ -> t
  in
  match access t [ `Exists ] with
  | Ok _ -> (
      match Core_unix.access t [ `Read; `Write ] with
      | Ok _ -> Ok t
      | Error _ -> Error Permissions)
  | Error _ -> (
      match String.rindex t '/' with
      | Some i -> validate (String.prefix t i)
      | None -> Error Infinite_recursion)

let paths () = List.filter_opt [ xdg_path; fallback_path ]
