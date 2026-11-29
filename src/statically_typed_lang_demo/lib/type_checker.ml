type node_t =
  | Num
  | String
  | List of node_t
  | Map of (node_t * node_t)
  | Struct of (string * node_t) list

type node = node_t * Ast.expr

let check_bounded ast' : node = failwith "UNREACHABLE"

let rec check_unbounded ast' : node =
  match Ast.(ast'.expr) with
  | Num _ -> (Num, ast')
  | Binary (e1, op, e2) -> (
    let type1, _ = check_unbounded e1 in
    let type2, _ = check_unbounded e2 in
    failwith "TODO"
  )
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
  | String _ -> (String, ast')
