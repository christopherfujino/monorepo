type t = Num of float | ListT of t list | StringT of string | BoolT of bool

val interpret : Type_checker.node_t -> Ast.expr -> t
val to_s : t -> string
