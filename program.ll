declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_main () {
 %x14 = alloca i64
 %x13 = alloca i64
 %x12 = alloca i64
 %x11 = alloca i64
 %x6 = alloca i64
 %x2 = alloca i64
 %x1 = alloca i1
 %x0 = alloca i64
 store i64 5, ptr %x0
 store i1 1, ptr %x1
 store i64 25, ptr %x2
 %x3 = load i64, ptr %x0
 %x4 = load i64, ptr %x2
 %x5 = icmp eq i64 %x3, %x4
 store i1 %x5, ptr %x1
 store i64 0, ptr %x6
 %x9 = load i1, ptr %x1
 br i1 %x9, label %x7, label %x8
x7:
 store i64 1, ptr %x6
 br label %x8
x8:
 %x10 = load i64, ptr %x6
 call void @print_integer (i64 %x10)
 store i64 1, ptr %x11
 store i64 2, ptr %x12
 store i64 3, ptr %x13
 %x15 = load i64, ptr %x11
 %x16 = load i64, ptr %x12
 %x17 = mul i64 %x15, %x16
 %x18 = load i64, ptr %x13
 %x19 = mul i64 %x17, %x18
 store i64 %x19, ptr %x14
 %x20 = load i64, ptr %x14
 ret i64 %x20
}