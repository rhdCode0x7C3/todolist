open Core

type t = string [@@deriving sexp, compare]

(* Test & debug *)
let pp fmt t = Sexp.pp_hum fmt (sexp_of_t t)

(* Conversion *)
let to_string t = t
let of_string t = t

type validate_error =
  | Write_permissions
  | Read_permissions
  | Root
  | Well_formed

let is_valid t =
  let is_well_formed t =
    let parts = String.split t ~on:'/' in
    let rec is_well_formed_inner = function
      | [] -> Ok t
      | h :: t ->
          if not (String.equal h "." || String.equal h "..") then
            is_well_formed_inner t
          else Error Well_formed
    in
    is_well_formed_inner parts
  in
  let exists t =
    match Sys_unix.file_exists t with
    | `Yes -> Ok true
    | `No -> Ok false
    | `Unknown -> Error Read_permissions
  in
  let is_writeable t =
    match Core_unix.access t [ `Write ] with
    | Ok () -> Ok t
    | _ -> Error Write_permissions
  in
  let is_readable t =
    match Core_unix.access t [ `Read ] with
    | Ok () -> Ok t
    | _ -> Error Read_permissions
  in
  let parent t =
    let parent = Stdlib.Filename.dirname t in
    if not (String.equal parent t) then Ok parent else Error Root
  in
  let open Result in
  is_well_formed t >>= fun t ->
  let rec is_valid_inner t =
    exists t >>= function
    | true -> is_readable t >>= is_writeable
    | false -> parent t >>= is_valid_inner
  in
  is_valid_inner t
