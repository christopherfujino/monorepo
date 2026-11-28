type t =
  | Num of float

let to_s = function
  | Num f -> Float.to_string f

(** User error *)
let user_error msg pos = failwith msg

(** Implementation error *)
let impl_error msg pos = failwith msg

(** This should never happen *)
let unreachable pos = failwith "Unreachable!"

let num_of_t Ast.{expr; pos = pos} = match expr with
  | Ast.Num f -> (f, pos)
  | _ -> impl_error "TODO: catch type error statically" pos

let interpret (node : Ast.expr) : t = match node.expr with
  | Num f -> Num f
  | Binary (e1, op, e2) -> (match op with
      | Plus -> (
        let (f1, _) = num_of_t e1 in
        let (f2, _) = num_of_t e2 in
        Num (f1 +. f2)
      )
      | Minus -> (
        let (f1, _) = num_of_t e1 in
        let (f2, _) = num_of_t e2 in
        Num (f1 -. f2)
      )
      | Product -> (
        let (f1, _) = num_of_t e1 in
        let (f2, _) = num_of_t e2 in
        Num (f1 *. f2)
      )
      | Divide -> (
        (* TODO: how to handle divide by zero *)
        let (f1, _) = num_of_t e1 in
        let (f2, pos2) = num_of_t e2 in
        if (f2 = 0.0) then user_error "divide by zero" pos2 else
        Num (f1 /. f2)
      )
  )
