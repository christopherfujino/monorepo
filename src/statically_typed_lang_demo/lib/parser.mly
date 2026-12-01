%{
open Ast
%}

%token <Lexing.position> PLUS
%token <Lexing.position> MINUS
%token <Lexing.position> PRODUCT
%token <Lexing.position> DIVIDE
%token <Lexing.position> LBRACKET
%token <Lexing.position> RBRACKET
%token <Lexing.position> COMMA
%token EOF
%token <float * Lexing.position> NUM
%token <string * Lexing.position> STRING
%token <Lexing.position> TRUE
%token <Lexing.position> FALSE

%start <expr> stmt

%%

stmt:
  | e = expr1; EOF { e }

expr1:
  | e1 = expr1; PLUS; e2 = expr2 {
    { expr = Binary(e1, Plus, e2);
      pos = e1.pos; }
  }
  | e1 = expr1; MINUS; e2 = expr2 {
    { expr = Binary(e1, Minus, e2);
      pos = e1.pos; }
  }
  | e = expr2 { e }

expr2:
  | e1 = expr2; PRODUCT; e2 = expr3 {
    {
      expr = Binary (e1, Product, e2);
      pos = e1.pos;
    }
  }
  | e1 = expr2; DIVIDE; e2 = expr3 {
    {
      expr = Binary (e1, Divide, e2);
      pos = e1.pos;
    }
  }
  | e = expr3 { e }

expr3:
  | e = list_literal { e }
  | str_pos = STRING {
    let (str, pos) = str_pos in
    {
      expr = String str;
      pos;
    }
  }
  | num_pos = NUM {
    let (num, pos) = num_pos in
    {
      expr = Num num;
      pos;
    }
  }
  | pos = TRUE {
    {
      expr = Bool true;
      pos;
    }
  }
  | pos = FALSE {
    {
      expr = Bool false;
      pos;
    }
  }

list_literal:
  | pos = LBRACKET; RBRACKET {
    {
      expr = List [];
      pos;
    }
  }
  (* expr_list will never end in COMMA *)
  | pos = LBRACKET; l = expr_list ; COMMA; RBRACKET {
    {
      expr = List (List.rev l);
      pos;
    }
  }
  | pos = LBRACKET; l = expr_list ; RBRACKET {
    {
      expr = List (List.rev l);
      pos;
    }
  }
  ;

(* arg-list or list literal, cannot end in comma, should be reversed *)
expr_list:
  | e = expr1 { [e] }
  | tl = expr_list; COMMA; e = expr1 { e :: tl }
