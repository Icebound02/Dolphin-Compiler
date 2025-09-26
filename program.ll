declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_main () {
 %x5 = alloca i1
 %x0 = alloca i64
 store i64 0, i64* %x0
 br i1 0, label %x7, label %x6
x6:
 store i1 0, i1* %x5
 br label %x8
x7:
 %x3 = call i64 @read_integer ()
 %x4 = icmp eq i64 1, %x3
 store i1 %x4, i1* %x5
 br label %x8
x8:
 %x9 = load i1, i1* %x5
 br i1 %x9, label %x1, label %x10
x1:
 store i64 1, i64* %x0
 br label %x2
x10:
 store i64 2, i64* %x0
 br label %x2
x2:
 %x11 = load i64, i64* %x0
 ret i64 %x11
}