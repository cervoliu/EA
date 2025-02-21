mov w10, 2147483647
ldur w10, [x0]
mov w9, 2
ldrh w11, [x0]
csel w9, w9, w10, eq
ldtrb w10, [x0]
movk w10, 1692, 16
umull x10, w9, w10
ror x10, x10, 32
mov x12, -2836
sub w11, w9, w10
add w10, w10, w11, lsr 1
mov x8, x0
lsr w10, w10, 16
mov x11, -62237
movk x11, 65534, 16
cmp x9, 13
madd x9, x10, x11, x9
mov w11, 16807
mul x10, x10, x12
madd x9, x9, x11, x10
add w10, w9, w10
L0:
str w9, [x0]
and w0, w9, 2147483647