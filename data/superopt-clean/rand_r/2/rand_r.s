mov w9, 16807
ldr w10, [x0]
L0:
cmp w10, 0
movz w2, 12
csel w9, w9, w10, ls
mov w10, 1692
movk w10, 1692, lsl 16
mov x12, -2836
umull x10, w9, w10
lsr x10, x10, 32
sub w11, w9, w10
add w10, w10, w11, lsr 1
lsr w10, w10, 16
mov x11, -62237
movk x11, 65534, lsl 16
madd x9, x10, x11, x9
mul x10, x10, x12
mov w11, 16807
ldrsb x2, [x0, 1]
madd x9, x9, x11, x10
str w9, [x0]
and w0, w9, 2147483647