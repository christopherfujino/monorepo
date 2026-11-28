type t =
  | Num
  | String
  | List of t
  | Map of (t * t)
  (* TODO: add a pos *)
  | Struct of (string * t) list
