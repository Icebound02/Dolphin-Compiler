declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_even (i64 %arg_x) {
 %x13 = alloca i64
 store i64 %arg_x, ptr %x13
 %x17 = load i64, ptr %x13
 %x18 = icmp eq i64 %x17, 0
 br i1 %x18, label %x15, label %x19
x15:
 ret i64 0
x14:
 br label %x16
x19:
 %x22 = load i64, ptr %x13
 %x23 = sub i64 %x22, 1
 %x21 = call i64 @dolphin_odd (i64 %x23)
 ret i64 %x21
x20:
 br label %x16
x16:
 unreachable
}

define i64 @dolphin_odd (i64 %arg_x) {
 %x2 = alloca i64
 store i64 %arg_x, ptr %x2
 %x6 = load i64, ptr %x2
 %x7 = icmp eq i64 %x6, 0
 br i1 %x7, label %x4, label %x8
x4:
 ret i64 1
x3:
 br label %x5
x8:
 %x11 = load i64, ptr %x2
 %x12 = sub i64 %x11, 1
 %x10 = call i64 @dolphin_even (i64 %x12)
 ret i64 %x10
x9:
 br label %x5
x5:
 unreachable
}

define i64 @dolphin_main () {
 %x1 = call i64 @dolphin_even (i64 5)
 ret i64 %x1
x0:
 unreachable
}