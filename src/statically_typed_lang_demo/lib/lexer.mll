{
  open Parser
}

let white = [' ' '\t']+
let num = '-'? ['0'-'9']+

(* TODO: update pos on newline *)
rule read =
  parse
  | white { read lexbuf }
  | num { NUM (float_of_string (Lexing.lexeme lexbuf), lexbuf.lex_start_p) }
  | '+' { PLUS lexbuf.lex_start_p}
  | '-' { MINUS lexbuf.lex_start_p}
  | '*' { PRODUCT lexbuf.lex_start_p}
  | '/' { DIVIDE lexbuf.lex_start_p}
  | ',' { COMMA lexbuf.lex_start_p}
  | '[' { LBRACKET lexbuf.lex_start_p}
  | ']' { RBRACKET lexbuf.lex_start_p}
  | '\n' { EOF }
  | eof { EOF }
