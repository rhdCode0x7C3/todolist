open Core

type error = [ `Display ]

let item (item : Item.t) =
  let status = item.status in
  let status, date =
    match status with
    | Todo d -> ("Todo", d)
    | Done d -> ("Done", d)
    | Cancelled d -> ("Cancelled", d)
  in
  let fdate =
    Printf.sprintf "%02d-%02d-%04d" date.tm_mday (date.tm_mon + 1)
      (date.tm_year + 1900)
  in
  Printf.sprintf "%s %s %s" fdate item.text status

let collection l = Ok (String.concat_lines (List.map ~f:item l) |> print_endline)
