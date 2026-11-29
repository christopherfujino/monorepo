type t = Num of float | ListT of t list | StringT of string

let rec to_s = function
  | Num f -> Float.to_string f
  | ListT ts ->
      let buffer = Buffer.create 16 in
      Buffer.add_string buffer "[";
      let _ =
        List.fold_left
          (fun is_first t' ->
            if is_first then (
              Buffer.add_string buffer (to_s t');
              false)
            else (
              Buffer.add_string buffer ", ";
              Buffer.add_string buffer (to_s t');
              false))
          true ts
      in
      Buffer.add_string buffer "]";
      Buffer.contents buffer
  | StringT str ->
      (* TODO handle escaping *)
      Printf.sprintf "\"%s\"" str

(** User error *)
let user_error msg pos = failwith msg

(** Implementation error *)
let impl_error msg pos = failwith msg

(** This should never happen *)
let unreachable pos = failwith "Unreachable!"

let num_of_t pos t' =
  match t' with
  | Num f -> f
  | _ -> impl_error "TODO: catch type error statically" ()

let rec interpret type' Ast.{ expr; pos } : t =
  match expr with
  | Ast.Num f -> Num f
  | Binary (e1, op, e2) -> (
      let f1 = interpret type' e1 |> num_of_t e1.pos in
      let f2 = interpret type' e2 |> num_of_t e2.pos in
      match op with
      | Plus -> Num (f1 +. f2)
      | Minus -> Num (f1 -. f2)
      | Product -> Num (f1 *. f2)
      | Divide ->
          if f2 = 0.0 then user_error "divide by zero" e2.pos else Num (f1 /. f2)
      )
  | List expressions ->
      let values = List.map (interpret type') expressions in
      ListT values
  | String str -> StringT str
