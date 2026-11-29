let specs = [ ("1 + 2", "3."); ("1 + 2 * 3", "7.") ]

open Statically_typed_lang_demo

let _ =
  let failures = ref [] in
  List.iter
    (fun (prog, expect) ->
      let buf = Lexing.from_string prog in
      let ast = Parser.stmt Lexer.read buf in
      let value = Interpreter.interpret ast in
      let actual = Interpreter.to_s value in
      if actual <> expect then
        failures :=
          Printf.sprintf
            "Failure with program \"%s\"\nExpected: \"%s\"\nActual: \"%s\"" prog
            expect actual
          :: !failures
      else ())
    specs;
  let num_failures = List.length !failures in
  let num_specs = List.length specs in
  if num_failures > 0 then (
    Printf.printf "%d of %d tests failed\n\n" num_failures num_specs;
    List.iter (fun failure -> print_endline failure) !failures)
  else Printf.printf "All %d tests passed\n" num_specs
