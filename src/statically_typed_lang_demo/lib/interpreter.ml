type t = Num of float | ListT of t list | StringT of string | BoolT of bool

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
  | BoolT b -> if b then "true" else "false"

(** User error *)
let user_error msg pos = failwith msg

(** Implementation error *)
let impl_error msg pos = failwith msg

(** This should never happen *)
let unreachable pos = failwith "Unreachable!"

let num_of_t pos = function
  | Num f -> f
  | _ -> impl_error "TODO: catch type error statically" ()

let string_of_t pos = function
  | StringT str -> str
  | _ -> impl_error "TODO: catch type error statically" ()

let list_of_t pos = function
  | ListT l -> l
  | _ -> impl_error "TODO: catch type error statically" ()

let rec interpret_plus type' (a1 : Ast.expr) (a2 : Ast.expr) =
  match type' with
  | Type_checker.Num ->
      let f1 = interpret type' a1 |> num_of_t a1.pos in
      let f2 = interpret type' a2 |> num_of_t a2.pos in
      Num (f1 +. f2)
  | String ->
      let s1 = interpret type' a1 |> string_of_t a1.pos in
      let s2 = interpret type' a2 |> string_of_t a2.pos in
      StringT (String.cat s1 s2)
  | List t' ->
      let l1 = interpret type' a1 |> list_of_t a1.pos in
      let l2 = interpret type' a2 |> list_of_t a2.pos in
      ListT (l1 @ l2)
  | Map _ | Struct _ | Bool -> impl_error "TODO: catch type error statically" ()

and interpret_minus type' a1 a2 =
  match type' with
  | Type_checker.Num ->
      let f1 = interpret type' a1 |> num_of_t Ast.(a1.pos) in
      let f2 = interpret type' a2 |> num_of_t Ast.(a2.pos) in
      Num (f1 -. f2)
  | String | List _ | Map _ | Struct _ | Bool ->
      impl_error "TODO: catch type error statically" ()

and interpret_product type' a1 a2 =
  match type' with
  | Type_checker.Num ->
      let f1 = interpret type' a1 |> num_of_t Ast.(a1.pos) in
      let f2 = interpret type' a2 |> num_of_t Ast.(a2.pos) in
      Num (f1 *. f2)
  | String | List _ | Map _ | Struct _ | Bool ->
      impl_error "TODO: catch type error statically" ()

and interpret_divide type' a1 a2 =
  match type' with
  | Type_checker.Num ->
      let f1 = interpret type' a1 |> num_of_t Ast.(a1.pos) in
      let f2 = interpret type' a2 |> num_of_t Ast.(a2.pos) in
      if f2 = 0.0 then user_error "divide by zero" a2.pos else Num (f1 /. f2)
  | String | List _ | Map _ | Struct _ | Bool ->
      impl_error "TODO: catch type error statically" ()

and interpret type' Ast.{ expr; pos } : t =
  match expr with
  | Ast.Num f -> Num f
  | Binary (e1, op, e2) -> (
      match op with
      | Plus -> interpret_plus type' e1 e2
      | Minus -> interpret_minus type' e1 e2
      | Product -> interpret_product type' e1 e2
      | Divide -> interpret_divide type' e1 e2)
  | List expressions ->
      let values = List.map (interpret type') expressions in
      ListT values
  | String str -> StringT str
  | Bool b -> BoolT b
