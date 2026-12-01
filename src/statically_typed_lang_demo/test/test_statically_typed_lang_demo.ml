type phase = LexParsing | TypeChecking | Interpreting

let green_specs =
  [
    ("1 + 2", "3.");
    ("1 + 2 * 3", "7.");
    ("[]", "[]");
    ("[1]", "[1.]");
    ("[1,2]", "[1., 2.]");
    ("[[1, 2]]", "[[1., 2.]]");
    ("\"Hello, world!\"", "\"Hello, world!\"");
    ("\"Hello\" + \"world\"", "\"Helloworld\"");
    ("true", "true");
    ("false", "false");
  ]

let red_specs =
  [
    ("1 + [1]", TypeChecking); ("\"Hi", LexParsing); ("1 + \"2\"", TypeChecking);
  ]

let phase_to_s = function
  | LexParsing -> "Lexing/Parsing"
  | TypeChecking -> "Type checking"
  | Interpreting -> "Interpreting"

open Statically_typed_lang_demo

let _ =
  let suite_success = ref true in
  let failures = ref [] in
  List.iter
    (fun (prog, expect) ->
      let phase = ref LexParsing in
      try
        let buf = Lexing.from_string prog in
        phase := LexParsing;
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
      with
      | Failure msg ->
          failures :=
            Printf.sprintf
              "Uncaught exception (%s)\nProgram: \"%s\"\nPhase: %s\n" msg prog
              (phase_to_s !phase)
            :: !failures
      | _ ->
          failures :=
            Printf.sprintf
              "Uncaught exception (??)\nProgram: \"%s\"\nPhase: %s\n" prog
              (phase_to_s !phase)
            :: !failures)
    green_specs;
  let num_failures = List.length !failures in
  let num_specs = List.length green_specs in
  if num_failures > 0 then (
    Printf.printf "%d of %d green tests failed\n\n" num_failures num_specs;
    List.iter (fun failure -> print_endline failure) !failures;
    suite_success := false)
  else Printf.printf "All %d green tests passed\n" num_specs;

  (* Red Specs *)
  failures := [];
  List.iter
    (fun (prog, expected_phase) ->
      let phase = ref LexParsing in
      try
        let buf = Lexing.from_string prog in
        let ast = Parser.stmt Lexer.read buf in
        phase := TypeChecking;
        let type', ast = Type_checker.check_unbounded ast in
        phase := Interpreting;
        let _ = Interpreter.interpret type' ast in
        failures :=
          Printf.sprintf
            "Expected an exception in the phase \"%s\" of \"%s\" but \
             compilation succeeded"
            (phase_to_s expected_phase)
            prog
          :: !failures
      with Failure msg ->
        if !phase <> expected_phase then
          failures :=
            Printf.sprintf "Expected an error in %s but got %s in %s\n%s"
              (phase_to_s expected_phase)
              msg (phase_to_s !phase) prog
            :: !failures)
    red_specs;

  let num_failures = List.length !failures in
  let num_specs = List.length red_specs in
  if num_failures > 0 then (
    Printf.printf "%d of %d red tests failed\n\n" (num_specs - num_failures)
      num_specs;
    List.iter (fun failure -> print_endline failure) !failures;
    suite_success := false)
  else Printf.printf "All %d red tests (successfully) failed\n" num_specs;
  if !suite_success then print_endline "Suite succeeded."
  else print_endline "\nSuite failed."
