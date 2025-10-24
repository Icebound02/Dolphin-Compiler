declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_main () {
 %x4 = alloca i64
 %x1 = alloca i64
 %x0 = alloca i64
 store i64 5, ptr %x0
 %x2 = load i64, ptr %x0
 %x3 = add i64 %x2, 15
 store i64 %x3, ptr %x1
 store i64 20, ptr %x4
 %x7 = load i64, ptr %x1
 %x8 = load i64, ptr %x4
 %x9 = icmp slt i64 %x7, %x8
 br i1 %x9, label %x5, label %x10
x5:
 store i64 1, ptr %x0
 br label %x6
x10:
 store i64 0, ptr %x0
 br label %x6
x6:
 %x11 = load i64, ptr %x0
 ret i64 %x11
}