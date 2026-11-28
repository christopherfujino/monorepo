type t = Num of float

let to_s = function Num f -> Float.to_string f

(** User error *)
let user_error msg pos = failwith msg

(** Implementation error *)
let impl_error msg pos = failwith msg

(** This should never happen *)
let unreachable pos = failwith "Unreachable!"

let num_of_t pos t' = match t' with Num f -> f
(*
  | _ -> impl_error "TODO: catch type error statically" ()
  *)

let rec interpret (node : Ast.expr) : t =
  match node.expr with
  | Num f -> Num f
  | Binary (e1, op, e2) -> (
      let f1 = interpret e1 |> num_of_t e1.pos in
      let f2 = interpret e2 |> num_of_t e2.pos in
      match op with
      | Plus -> Num (f1 +. f2)
      | Minus -> Num (f1 -. f2)
      | Product -> Num (f1 *. f2)
      | Divide ->
          if f2 = 0.0 then user_error "divide by zero" e2.pos else Num (f1 /. f2)
      )
  | List _ -> impl_error "TODO" node.pos
