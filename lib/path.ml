open Core

type t = string [@@deriving sexp, compare]

(* Errors *)
type error =
  [ `Write_permissions of string
  | `Read_permissions of string
  | `Non_existent of string
  | `Root
  | `Well_formed of string ]

(* Test & debug *)
let pp fmt t = Sexp.pp_hum fmt (sexp_of_t t)

(* Conversion *)
let to_string t = t
let of_string t = t

let is_valid t =
  let is_well_formed t =
    let parts = String.split t ~on:'/' in
    let rec is_well_formed_inner = function
      | [] -> Ok t
      | hd :: tl ->
          if not (String.equal hd "." || String.equal hd "..") then
            is_well_formed_inner tl (* is_well_formed_inner tl *)
          else Error (`Well_formed t)
    in
    is_well_formed_inner parts
  in
  let exists t =
    match Sys_unix.file_exists t with
    | `Yes -> Ok true
    | `No -> Ok false
    | `Unknown -> Error (`Read_permissions t)
  in
  let is_writeable t =
    match Core_unix.access t [ `Write ] with
    | Ok () -> Ok t
    | _ -> Error (`Write_permissions t)
  in
  let is_readable t =
    match Core_unix.access t [ `Read ] with
    | Ok () -> Ok t
    | _ -> Error (`Read_permissions t)
  in
  let parent t =
    let parent = Stdlib.Filename.dirname t in
    if not (String.equal parent t) then Ok parent else Error `Root
  in
  let open Result in
  is_well_formed t >>= fun t ->
  let rec is_valid_inner t =
    exists t >>= function
    | true -> is_readable t >>= is_writeable
    | false -> parent t >>= is_valid_inner
  in
  match is_valid_inner t with Ok _ -> Ok t | Error e -> Error e
