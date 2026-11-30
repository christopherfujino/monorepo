type node_t =
  | Num
  | String
  | List of node_t
  | Map of (node_t * node_t)
  | Struct of (string * node_t) list

let rec node_t_to_s = function
  | Num -> "Number"
  | String -> "String"
  | List t' -> Printf.sprintf "List<%s>" @@ node_t_to_s t'
  | Map (k, v) -> Printf.sprintf "Map<%s, %s>" (node_t_to_s k) (node_t_to_s v)
  | Struct _ -> failwith "TODO"

type node = node_t * Ast.expr

let type_failure type1 type2 =
  failwith
  @@ Printf.sprintf "Expected type %s but got type %s" (node_t_to_s type1)
       (node_t_to_s type2)

let check_bounded ast' : node = failwith "UNREACHABLE"

(* Check AST node *)
let rec check_unbounded (ast' : Ast.expr) : node =
  match ast'.expr with
  | Num _ -> (Num, ast')
  | Binary (e1, op, e2) -> (
      let type1, _ = check_unbounded e1 in
      let type2, _ = check_unbounded e2 in
      if type1 = type2 then () else type_failure type1 type2;

      match type1 with
      | Num -> (type1, ast')
      | String -> (
          match op with
          | Plus -> (type1, ast')
          | Minus | Product | Divide -> failwith "unsupported operation")
      | List _ -> (
          match op with
          (* concat two lists *)
          | Plus -> (type1, ast')
          | Minus | Product | Divide -> failwith "unsupported operation")
      | Map _ -> failwith "TODO"
      | Struct _ -> failwith "TODO")
  | String _ -> (String, ast')
  | List expressions -> (
      let type' =
        List.fold_left
          (fun type_opt expr ->
            let type', _ = check_unbounded expr in
            match type_opt with
            | None -> Some type'
            | Some type'' ->
                if type' = type'' then Some type' else failwith "Type error!")
          None expressions
      in
      match type' with
      | Some type' -> (type', ast')
      (* TODO: how to handle empty lists? *)
      | None -> failwith "TODO: how to handle empty lists?")
