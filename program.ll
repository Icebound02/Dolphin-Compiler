declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_main () {
 %x71 = alloca i64
 %x68 = alloca i1
 %x65 = alloca i64
 %x60 = alloca i1
 %x45 = alloca i1
 %x34 = alloca i1
 %x30 = alloca i1
 %x7 = alloca i1
 %x4 = alloca i64
 %x1 = alloca i1
 %x0 = alloca i64
 store i64 1, ptr %x0
 store i1 1, ptr %x1
 %x2 = load i64, ptr %x0
 %x3 = add i64 %x2, 1
 store i64 %x3, ptr %x0
 %x5 = load i64, ptr %x0
 %x8 = icmp eq i64 5, 0
 br i1 %x8, label %x10, label %x9
x10:
 call void @error_div_by_zero ()
 unreachable
x9:
 %x6 = sdiv i64 10, 5
 %x11 = mul i64 %x5, %x6
 store i64 %x11, ptr %x4
 %x12 = load i64, ptr %x4
 %x13 = load i64, ptr %x0
 %x14 = srem i64 %x12, %x13
 store i64 %x14, ptr %x4
 %x15 = load i64, ptr %x4
 %x16 = load i64, ptr %x0
 %x17 = icmp slt i64 %x15, %x16
 store i1 %x17, ptr %x1
 %x23 = load i64, ptr %x0
 %x24 = load i64, ptr %x4
 %x25 = icmp sle i64 %x23, %x24
 br i1 %x25, label %x21, label %x26
x21:
 %x18 = load i64, ptr %x0
 %x19 = load i64, ptr %x4
 %x20 = icmp sgt i64 %x18, %x19
 store i1 %x20, ptr %x1
 br label %x22
x26:
 %x27 = load i64, ptr %x0
 %x28 = load i64, ptr %x4
 %x29 = icmp eq i64 %x27, %x28
 store i1 %x29, ptr %x1
 br label %x22
x22:
 %x31 = load i64, ptr %x0
 %x32 = load i64, ptr %x4
 %x33 = icmp sge i64 %x31, %x32
 store i1 %x33, ptr %x30
 %x35 = load i64, ptr %x0
 %x36 = load i64, ptr %x4
 %x37 = icmp ne i64 %x35, %x36
 store i1 %x37, ptr %x34
 %x43 = load i1, ptr %x30
 br i1 %x43, label %x47, label %x46
x46:
 store i1 0, ptr %x45
 br label %x48
x47:
 %x44 = load i1, ptr %x34
 store i1 %x44, ptr %x45
 br label %x48
x48:
 %x49 = load i1, ptr %x45
 br i1 %x49, label %x41, label %x42
x41:
 %x38 = load i64, ptr %x0
 %x39 = load i64, ptr %x4
 %x40 = add i64 %x38, %x39
 store i64 %x40, ptr %x0
 br label %x42
x42:
 %x58 = load i1, ptr %x30
 br i1 %x58, label %x61, label %x62
x61:
 store i1 1, ptr %x60
 br label %x63
x62:
 %x59 = load i1, ptr %x34
 store i1 %x59, ptr %x60
 br label %x63
x63:
 %x64 = load i1, ptr %x60
 br i1 %x64, label %x56, label %x57
x56:
 %x50 = load i64, ptr %x0
 %x51 = load i64, ptr %x0
 %x52 = load i64, ptr %x4
 %x53 = add i64 %x52, 4
 %x54 = mul i64 %x51, %x53
 %x55 = add i64 %x50, %x54
 store i64 %x55, ptr %x0
 br label %x57
x57:
 %x66 = load i64, ptr %x0
 %x67 = sub i64 0, %x66
 store i64 %x67, ptr %x65
 %x69 = load i1, ptr %x1
 %x70 = xor i1 1, %x69
 store i1 %x70, ptr %x68
 store i64 2, ptr %x71
 %x72 = load i64, ptr %x71
 call void @print_integer (i64 %x72)
 %x73 = load i64, ptr %x0
 call void @print_integer (i64 %x73)
 %x74 = load i64, ptr %x65
 ret i64 %x74
}