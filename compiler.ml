(* Compilers lecture demo 2025-09-18 *)

(* This file is incomplete; see the handbook and the lecture for the explanation on 
   how to complete this
 *)
open Ll
open Ast

exception Unimplemented

let compile_prog_from_ast prog = 
  PrintBox_text.output stdout (Pretty.program_to_tree prog);
  Printf.printf "\n";
  let tprog = Semant.typecheck_prog prog  in match tprog with
  | Some tpr -> PrintBox_text.output stdout (TypedPretty.program_to_tree tpr);
  Printf.printf "\n"; 
  let prog = Translator.translate_prog tpr in Some prog
  | None -> None