declare void @print_integer(i64)
declare i64 @read_integer()
declare void @error_div_by_zero()

define i64 @dolphin_main () {
 %x87 = alloca i64
 %x86 = alloca i64
 %x85 = alloca i64
 %x72 = alloca i64
 %x71 = alloca i64
 %x64 = alloca i1
 %x49 = alloca i64
 %x28 = alloca i64
 %x6 = alloca i64
 %x1 = alloca i64
 %x0 = alloca i64
 store i64 10, ptr %x0
 store i64 0, ptr %x1
 store i64 1, ptr %x6
 br label %x3
x2:
 %x10 = load i64, ptr %x6
 %x11 = add i64 %x10, 1
 store i64 %x11, ptr %x6
 br label %x3
x3:
 %x7 = load i64, ptr %x6
 %x8 = load i64, ptr %x0
 %x9 = icmp sle i64 %x7, %x8
 br i1 %x9, label %x4, label %x5
x4:
 %x12 = load i64, ptr %x1
 %x13 = load i64, ptr %x6
 %x14 = add i64 %x12, %x13
 store i64 %x14, ptr %x1
 br label %x2
x5:
 br label %x16
x15:
 %x19 = load i64, ptr %x1
 %x20 = sub i64 %x19, 1
 store i64 %x20, ptr %x1
 br label %x16
x16:
 br label %x17
x17:
 %x24 = load i64, ptr %x1
 %x25 = icmp eq i64 %x24, 10
 br i1 %x25, label %x22, label %x26
x22:
 br label %x18
x21:
 br label %x23
x26:
 br label %x15
x27:
 br label %x23
x23:
 br label %x15
x18:
 store i64 0, ptr %x28
 br label %x30
x29:
 br label %x30
x30:
 br label %x31
x31:
 %x33 = load i64, ptr %x1
 %x34 = add i64 %x33, 1
 store i64 %x34, ptr %x1
 %x38 = load i64, ptr %x1
 %x39 = icmp sgt i64 %x38, 20
 br i1 %x39, label %x36, label %x40
x36:
 br label %x32
x35:
 br label %x37
x40:
 %x41 = load i64, ptr %x28
 %x42 = add i64 %x41, 1
 store i64 %x42, ptr %x28
 %x43 = load i64, ptr %x28
 call void @print_integer (i64 %x43)
 br label %x29
x44:
 br label %x37
x37:
 br label %x29
x32:
 store i64 20, ptr %x49
 br label %x46
x45:
 br label %x46
x46:
 br label %x47
x47:
 %x50 = load i64, ptr %x49
 call void @print_integer (i64 %x50)
 br label %x48
x51:
 br label %x45
x48:
 br label %x53
x52:
 br label %x53
x53:
 %x56 = load i64, ptr %x28
 %x57 = icmp slt i64 %x56, 30
 br i1 %x57, label %x54, label %x55
x54:
 %x58 = load i64, ptr %x28
 %x59 = add i64 %x58, 1
 store i64 %x59, ptr %x28
 br label %x52
x55:
 store i1 1, ptr %x64
 br label %x61
x60:
 br label %x61
x61:
 %x65 = load i1, ptr %x64
 %x66 = icmp eq i1 %x65, 1
 br i1 %x66, label %x62, label %x63
x62:
 store i64 0, ptr %x71
 store i64 10, ptr %x72
 br label %x68
x67:
 %x76 = load i64, ptr %x71
 %x77 = add i64 %x76, 1
 store i64 %x77, ptr %x71
 br label %x68
x68:
 %x73 = load i64, ptr %x71
 %x74 = load i64, ptr %x72
 %x75 = icmp slt i64 %x73, %x74
 br i1 %x75, label %x69, label %x70
x69:
 %x82 = load i64, ptr %x71
 %x83 = icmp eq i64 %x82, 5
 br i1 %x83, label %x80, label %x81
x80:
 %x78 = load i64, ptr %x71
 call void @print_integer (i64 %x78)
 store i1 0, ptr %x64
 br label %x67
x79:
 br label %x81
x81:
 br label %x67
x70:
 br label %x60
x63:
 %x84 = load i64, ptr %x28
 call void @print_integer (i64 %x84)
 store i64 69, ptr %x85
 store i64 420, ptr %x86
 %x88 = load i64, ptr %x85
 %x89 = load i64, ptr %x86
 %x90 = add i64 %x88, %x89
 store i64 %x90, ptr %x87
 %x91 = load i64, ptr %x1
 %x92 = load i64, ptr %x87
 %x93 = add i64 %x91, %x92
 ret i64 %x93
}