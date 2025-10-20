open Parser
let _ = 
  let buffer = Lexing.from_channel stdin in
  let rec printParsing () = 
    let lexres = Lexer.token buffer in 
    match lexres with  
        | EOF -> Printf.printf "Found EOF: \n"
        | INT_LIT i -> Printf.printf "Found Int: %Ld \n" i; printParsing()
        | IDENT i -> Printf.printf "Found identifier: %s \n" i; printParsing()
        | _ -> Printf.printf "Found unknown \n"; printParsing()
  in printParsing () 
  
