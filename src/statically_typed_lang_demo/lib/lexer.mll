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
  | "true" { TRUE lexbuf.lex_start_p }
  | "false" { FALSE lexbuf.lex_start_p }
  | '+' { PLUS lexbuf.lex_start_p}
  | '-' { MINUS lexbuf.lex_start_p}
  | '*' { PRODUCT lexbuf.lex_start_p}
  | '/' { DIVIDE lexbuf.lex_start_p}
  | ',' { COMMA lexbuf.lex_start_p}
  | '[' { LBRACKET lexbuf.lex_start_p}
  | ']' { RBRACKET lexbuf.lex_start_p}
  | '"' { read_string lexbuf.lex_start_p (Buffer.create 16) lexbuf }
  | '\n' { EOF }
  | eof { EOF }

and read_string pos buf =
  parse
  | '"' { STRING (Buffer.contents buf, pos) }
  | [^ '"']+
    { Buffer.add_string buf (Lexing.lexeme lexbuf);
      read_string pos buf lexbuf
    }
  | _ { failwith ("Illegal string character: " ^ Lexing.lexeme lexbuf) }


  (* TODO: implement escaping *)
