declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_main () {
 %x0 = alloca i64
 store i64 5, ptr %x0
 store i64 10, ptr %x0
 %x4 = load i64, ptr %x0
 %x5 = icmp eq i64 10, %x4
 br i1 %x5, label %x2, label %x3
x2:
 ret i64 1
x1:
 br label %x3
x3:
 %x6 = load i64, ptr %x0
 ret i64 %x6
}