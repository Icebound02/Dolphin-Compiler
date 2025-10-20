{

exception Err of string

open Parser

let comment_counter = ref 0
}

let digit = ['0'-'9']


rule token = parse
| eof            { EOF } 
| '('            { LPAREN }
| [' ' '\t']            { token lexbuf }
| '\n'           { Lexing.new_line lexbuf; token lexbuf }
| digit+ as i    { INT_LIT (Int64.of_int (int_of_string i)) }
| "//"           { single_line_comment lexbuf }
| "/*"           {multi_line_comment lexbuf}
| _ as c         { raise (Err (Printf.sprintf "Unknown character '%c'." c)) }

and single_line_comment = parse
| '\n'          { Lexing.new_line lexbuf; token lexbuf }
| _             { single_line_comment lexbuf }

and multi_line_comment = parse 
| '\n'          { Lexing.new_line lexbuf; multi_line_comment lexbuf}
| "/*"          {comment_counter := !comment_counter + 1; multi_line_comment lexbuf}
| "*/"          {if !comment_counter == 0 then token lexbuf else 
                     let _ = comment_counter := !comment_counter -1 in multi_line_comment lexbuf}
| _             {multi_line_comment lexbuf}