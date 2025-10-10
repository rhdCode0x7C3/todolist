type t = Item.t list [@@deriving sexp]

let mylist : t =
  [
    Item.create "I'm an item";
    Item.create "And I'm another item";
    Item.create "I'm a completed item" |> Item.complete;
    Item.create "And I'm a cancelled item" |> Item.cancel;
  ]

(* let my_other_list : t = *)
(*   [ Item.create "I came from here"; Item.create "And I came from there" ] *)

(* val read : Item.status option -> t *)
let read () = mylist
let to_strings t = List.map (fun item -> Item.to_string item) t

(* let write list to_file = *)
(*   let oc = Out_channel.open_text to_file in *)
(*   Out_channel.output_string oc list; *)
(*   Out_channel.close oc *)
