declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_main () {
 %x8 = alloca i64
 %x6 = alloca i1
 %x7 = call i1 @dolphin_equal (i64 1, i64 1)
 store i1 %x7, ptr %x6
 store i64 0, ptr %x8
 %x11 = load i1, ptr %x6
 %x12 = icmp eq i1 %x11, 1
 br i1 %x12, label %x9, label %x10
x9:
 store i64 1, ptr %x8
 br label %x10
x10:
 %x14 = load i64, ptr %x8
 ret i64 %x14
x13:
 unreachable
}

define i1 @dolphin_equal (i64 %arg_x, i64 %arg_y) {
 %x1 = alloca i64
 %x0 = alloca i64
 store i64 %arg_y, ptr %x0
 store i64 %arg_x, ptr %x1
 %x3 = load i64, ptr %x1
 %x4 = load i64, ptr %x0
 %x5 = icmp eq i64 %x3, %x4
 ret i1 %x5
x2:
 unreachable
}