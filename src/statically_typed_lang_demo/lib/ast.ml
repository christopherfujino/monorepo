module Type = struct
  type t =
    | Num
    | String
    | List of t
    | Map of (t * t)
    (* TODO: add a pos *)
    | Struct of (string * t) list
end

type expr = { expr : expr_t; pos : Lexing.position}
and operator = Plus | Minus | Product | Divide
and expr_t =
  | Num of float
  | Binary of expr * operator * expr
  | List of Type.t * expr_t List.t
