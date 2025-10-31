(* Compilers lecture demo 2025-09-18 *)

(* This file is incomplete; see the handbook and the lecture for the explanation on 
   how to complete this
 *)

open Lexer
open Lexing

exception Unimplemented

let compile_prog_from_ast prog = raise Unimplemented
  (*
  PrintBox_text.output stdout (Pretty.program_to_tree prog);
  Printf.printf "\n";
  let tprog = Semant.typecheck_prog prog  in match tprog with
  | Some tpr -> PrintBox_text.output stdout (TypedPretty.program_to_tree tpr);
  Printf.printf "\n"; 
  let prog = Translator.translate_prog tpr in Some prog
  | None -> None
  *)


let print_position outx lexbuf =
  let pos = lexbuf.lex_curr_p in
  Printf.fprintf outx "%s:%d:%d" pos.pos_fname
    pos.pos_lnum (pos.pos_cnum - pos.pos_bol + 1)
let parse_with_error lexbuf =
  try Parser.prog Lexer.token lexbuf with
  | Err msg ->
    Printf.fprintf stderr "%a: %s\n" print_position lexbuf msg;
    None
  | Parser.Error ->
    Printf.fprintf stderr "%a: syntax error\n" print_position lexbuf;
    None

let parse_and_print lexbuf =
  let astopt = parse_with_error lexbuf in astopt


    
let compile_prog_from_filename filename =
  let ic = open_in filename in
  let lexbuf = Lexing.from_channel ic in
  lexbuf.lex_curr_p <- { lexbuf.lex_curr_p with pos_fname = filename };
  let ast = parse_and_print lexbuf in
  close_in ic;
  match ast with
  | Some a->
    let llprog = compile_prog_from_ast a in
    llprog
  | None -> None




