let specs =
  [
    ("1 + 2", "3.");
    ("1 + 2 * 3", "7.");
    ("[]", "[]");
    ("[1]", "[1.]");
    ("[1,2]", "[1., 2.]");
    ("[[1, 2]]", "[[1., 2.]]");
    ("\"Hello, world!\"", "\"Hello, world!\"");
    ("\"Hello\" + \"world\"", "\"Helloworld\"");
  ]

type phase = Lexing | Parsing | TypeChecking | Interpreting

let phase_to_s = function
  | Lexing -> "Lexing"
  | Parsing -> "Parsing"
  | TypeChecking -> "Type checking"
  | Interpreting -> "Interpreting"

open Statically_typed_lang_demo

let _ =
  let failures = ref [] in
  List.iter
    (fun (prog, expect) ->
      let phase = ref Lexing in
      try
        let buf = Lexing.from_string prog in
        phase := Parsing;
        let ast = Parser.stmt Lexer.read buf in
        phase := TypeChecking;
        let type', ast = Type_checker.check_unbounded ast in
        phase := Interpreting;
        let value = Interpreter.interpret type' ast in
        let actual = Interpreter.to_s value in
        if actual <> expect then
          failures :=
            Printf.sprintf
              "Failure with program \"%s\"\nExpected: \"%s\"\nActual: \"%s\"\n"
              prog expect actual
            :: !failures
        else ()
      with Failure msg ->
        failures :=
          Printf.sprintf "Uncaught exception (%s)\nProgram: \"%s\"\nPhase: %s\n" msg
            prog (phase_to_s !phase)
          :: !failures)
    specs;
  let num_failures = List.length !failures in
  let num_specs = List.length specs in
  if num_failures > 0 then (
    Printf.printf "%d of %d tests failed\n\n" num_failures num_specs;
    List.iter (fun failure -> print_endline failure) !failures)
  else Printf.printf "All %d tests passed\n" num_specs
