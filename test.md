# Tests
Here is the list of our tests and the :
````OCaml
(* --- Test 1 (Works) ---*)
(*
var x = 5;
var y = x + 15;
var z = 20;
if (y < z) then {x = 1;} else {x = 0}
return x;
*)

(* --- Test 2 (TypeMismatch) --- *)
(* 
var x = true;
x = 5;
return 1;
*) 

(* --- Test 3 (IncorrectParamLength) --- *)
(*
read_integer(5);
return 5;
*)

(* --- Test 4 (FunParamTypeMismatch) --- *)
(*
var x = false;
print_integer(x);
return 8;
*)

(* --- Test 5 (ExpectedFunctionIdentifier)*)
(*
var x = false;
x();
return 1;
*)

(* --- Test 6 (IdentifierDoesNotExist) ---*)
(*
var x = 23;
y();
return x;
*)

(* --- Test 7 (DeclCantBeVoid) ---*)
(*
var x = print_integer(2);
var y = x + 2;
return y;
*)

(* --- Test 8 (MissingReturnStatement) ---*)
(*
var x = 2;
var y = (8 * x);
var z = (y / 2);
*)

(* --- Test 9 (TypeMismatch) ---*)
(*
var x = (2 + true);
var y = (2 - false);
var z = (2 * true);
var a = (2 / false);
var b = (2 % true);
return x;
*)

(* --- Test 10 (Works) --- *)
(*
var x = 1;
var y = true;
x = x + 1;
var z = x * (10 / 5);
z = z % x;
//x = 2, y = true, z = 0
y = z < x;
if (x <= z) {y = (x > z);} else {y = (x == z);}
var a = x >= z;
var b = x != z;
// y = false, a = true, b = false
if (a && b) {x = (x + z);}
if (a || b) {x = (x + (x * (z + 4)));}
var negx = -x;
var noty = !y;
// x = 10, negx = -10, y = false, noty = true
{
var x = 2;    
print_integer(x);
}
print_integer(x);

return negx;
*)

(* --- Test 11 (ComparingIncompatibleTypes) --- *)
(*
var x = 2;
var y = true;
var z = (x == y);
return 1;
*)

(* --- Test 12 (TypeMismatch) --- *)
(*
var x = true;
var y = false;
var a = 1;
var b = 2;
var c = (x < y);
var d = (x <= y);
var e = (x > y);
var f = (x >= y);

if (1 < 2) {a = 1;} else {a = 2;}
return a;
*)

(* --- Test 13 (ComparingIncompatibleTypes)--- *)
(*
var x = true;
var y = false;
var a = 1;
var b = 2;
var c = (a == b);
var d = (a != b);
var e = (x == y);
var f = (x != y);
//Doesnt work
var g = (a == x);
var h = (b != y);

return a;
*)

(* --- Test 14 (TypeMismatch)--- *)
(*
var x = true;
var y = false;
var a = 1;
var b = 2;
var c = (x && y);
var d = (x || y);
var e = (a && b);
var f = (a || b);

return a;
*)

(* --- Test 15 (IDK) --- *)
(*
var print_integer = 10;
print_integer(12);

return 1;
*)

(* --- Test 16 (InvalidExpressionStmt) --- *)
(*
(5+5);
5;
true;
-5;
var x = -5;
x;

return 5;
*)

(* --- Test 17 (div by zero)---*)
(*
var x = 12;
var y = x / 0;
return y;
*)

(* --- Test 18 (read_integer) (works) ---*)
(*
var x = read_integer();
return x;
*)

(* --- Test 19 (Short curciting)--- *)
(*
var x = 0;
if (true || 1 == read_integer()) {
    x = 1;
} else {x = 2;}

return x;
*)

(* --- Test 20 (Short circuting)--- *)
(*
var x = 0;
if (false && 1 == read_integer()) {
    x = 1;
} else {x = 2;}

return x;
*)

(* --- Test 21 (TypeMismatch) ---*)
(*
var x : int = 3;
var y : int = false;
return x; 
*)

(* --- Test 22 (BreakOutsideLoop) ---
break;

return 1;
*)

(* --- Test 23 (ContinueOutsideLoop) ---
continue;

return 1;
*)

(* --- Test 24 (Works) ---
var loop = 10;
var x = 0;
for (var i = 1; i <= loop; i = i + 1){
    x = x + i;
}

for (;;x = x - 1){
    if (x == 10) {
        break;
    }
    else {
        continue;
    }
}
var y = 0;
for (;;) {
    x = x + 1;
    if (x > 20) {
        break;
    }
    else {
        y = y + 1;
        print_integer(y);
        continue;
    }
}
for (var z = 20;;) {
    print_integer(z);
    break;
}
for (;y < 30;){
    y = y + 1;
}
for (var f = true; f == true;) {
    for (var j = 0, k = 10; j < k; j = j + 1){
        if (j == 5) {
            print_integer(j);
            f = false;
            continue;
        }
    }
}
print_integer(y);

var k : int = 69, z = 420, h = k + z;
return x + h;
*)

(* --- Test 25 (Works) ---

var x = 0, y = 10, z = 420;
while (true) {
    x = x + 2;
    if (y - x == 0) {
        break;
    }
    else {
        y = y + 1;
    }
    continue;
}

while (z != 69) {
    z = z - 1;
}

return 0;
*)
````
