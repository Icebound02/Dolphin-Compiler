{

exception Err of string

open Parser

let comment_counter = ref 0

let string_buffer = Buffer.create 256
}

let digit = ['0'-'9']
let valid_id = ['a'-'z'] | ['A'-'Z'] | '_'
let identifier = (valid_id+ (valid_id | digit)*)

rule token = parse
| eof            { EOF } 
| '('            { LPAREN }
| ')'            { RPAREN }
| [' ' '\t']            { token lexbuf }
| '\n'           { Lexing.new_line lexbuf; token lexbuf }
| digit+  as i    { INT_LIT (Int64.of_int (int_of_string i)) }
| "//"           { single_line_comment lexbuf }
| "/*"           { multi_line_comment lexbuf }
| "true"         { TRUE }
| "false"        { FALSE }
| "nil"          { NIL }
| "var"          { VAR }
| "if"           { IF }
| "else"         { ELSE }
| "while"        { WHILE }
| "for"          { FOR }
| "break"        { BREAK }
| "continue"     { CONTINUE }
| "return"       { RETURN }
| "int"          { INT }
| "byte"         { BYTE }
| "bool"         { BOOL }
| "string"       { STRING }
| "void"         { VOID }
| "record"       { RECORD }
| "new"          { NEW }
| "length_of"    { LENGTHOF }
| identifier as i     { IDENT i }
| '+'            { PLUS }
| '-'            { MINUS }
| '/'            { DIV }
| '*'            { MUL }
| '%'            { REM }
| '<'            { LT }
| '>'            { GT }
| ">="           { GE }
| "<="           { LE }
| "=="           { EQ }
| "!="           { NEQ }
| "||"           { LOR }
| "&&"           { LAND }
| '!'            { LNOT }
| '.'            { DOT }
| ','            { COMMA }
| ';'            { SEMICOLON }
| ':'            { COLON }
| '{'            { LBRACKET }
| '}'            { RBRACKET }
| '['            { LBRACE }
| ']'            { RBRACE }
| '='            { ASSIGN }
| '"'            {Buffer.clear string_buffer; string_start lexbuf}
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

and string_start = parse
| '"'            {
                    let s = Buffer.contents string_buffer in
                    let unescaped =
                      try Scanf.unescaped s
                      with _ -> raise (Err "Invalid escape in string literal")
                    in
                    STRING_LIT unescaped
                 }
| '\\' (_ as c)  { Buffer.add_char string_buffer '\\'; Buffer.add_char string_buffer c; string_start lexbuf }
| '\n'           { Lexing.new_line lexbuf; Buffer.add_char string_buffer '\n'; string_start lexbuf }
| _ as c         { Buffer.add_char string_buffer c; string_start lexbuf }