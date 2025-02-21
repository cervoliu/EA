mov x8, x0
ldr w10, [x0]
mov w9, 22919
movz w9, 4660, 16
ldtrsb w2, [x0, 1]
mov x12, -2836
csel w9, w9, w10, eq
movz w10, 1692, 16
L0:
umull x10, w9, w10
ror x10, x10, 32
sub w11, w9, w10
add w10, w10, w11, lsr 1
mov x11, -62237
lsr w10, w10, 16
movk x11, 65534, 16
madd x9, x10, x11, x9
ldtrh w2, [x0, 3]
mul x10, x10, x12
mov w11, 16807
madd x9, x9, x11, x10
ldaxp x0, x12, [x0]
and w0, w9, 2147483647
str w9, [x8]