declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_main () {
 %x18 = call i64 @dolphin_hello ()
 ret i64 %x18
x17:
 unreachable
}

define i64 @dolphin_hello () {
 %x7 = alloca i64
 %x6 = alloca i64
 %x0 = alloca i64
 %x1 = add i64 4, 1
 store i64 1, ptr %x0
 store i64 0, ptr %x6
 store i64 9, ptr %x7
 br label %x3
x2:
 %x10 = load i64, ptr %x6
 %x11 = add i64 %x10, 1
 store i64 %x11, ptr %x6
 %x12 = load i64, ptr %x7
 %x13 = sub i64 %x12, 1
 store i64 %x13, ptr %x7
 br label %x3
x3:
 %x8 = load i64, ptr %x6
 %x9 = icmp slt i64 %x8, 10
 br i1 %x9, label %x4, label %x5
x4:
 %x14 = load i64, ptr %x6
 call void @print_integer (i64 %x14)
 br label %x2
x5:
 %x16 = load i64, ptr %x0
 ret i64 %x16
x15:
 unreachable
}