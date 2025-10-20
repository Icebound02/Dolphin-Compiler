{

exception Err of string

open Parser

}

let digit = ['0'-'9']

rule token = parse
| eof            { EOF } 
| '('            { LPAREN }
| [' ' '\t']            { token lexbuf }
| '\n'           { Lexing.new_line lexbuf; token lexbuf }
| digit+ as i    { INT_LIT (Int64.of_int (int_of_string i)) }
| "//"           { single_line_comment lexbuf }
| _ as c         { raise (Err (Printf.sprintf "Unknown character '%c'." c)) }

and single_line_comment = parse
| '\n'          { Lexing.new_line lexbuf; token lexbuf }
| _             { single_line_comment lexbuf }