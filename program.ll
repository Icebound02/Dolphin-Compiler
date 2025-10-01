declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_main () {
 %x2 = alloca i64
 %x1 = alloca i64
 %x0 = alloca i64
 store i64 0, ptr %x0
 store i64 10, ptr %x1
 store i64 420, ptr %x2
 br label %x3
x3:
 %x4 = icmp eq i1 1, 1
 br i1 %x4, label %x5, label %x6
x5:
 %x7 = load i64, ptr %x0
 %x8 = add i64 %x7, 2
 store i64 %x8, ptr %x0
 %x12 = load i64, ptr %x1
 %x13 = load i64, ptr %x0
 %x14 = sub i64 %x12, %x13
 %x15 = icmp eq i64 %x14, 0
 br i1 %x15, label %x10, label %x16
x10:
 br label %x6
x9:
 br label %x11
x16:
 %x17 = load i64, ptr %x1
 %x18 = add i64 %x17, 1
 store i64 %x18, ptr %x1
 br label %x11
x11:
 br label %x3
x19:
 br label %x3
x6:
 br label %x20
x20:
 %x21 = load i64, ptr %x2
 %x22 = icmp ne i64 %x21, 69
 %x23 = icmp eq i1 %x22, 1
 br i1 %x23, label %x24, label %x25
x24:
 %x26 = load i64, ptr %x2
 %x27 = sub i64 %x26, 1
 store i64 %x27, ptr %x2
 br label %x20
x25:
 %x28 = load i64, ptr %x2
 ret i64 %x28
}