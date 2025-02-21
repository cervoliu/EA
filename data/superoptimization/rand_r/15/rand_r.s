mov w12, 22919
umnegl x11, w0, w12
ldr w10, [x0]
mov x12, -2836
L0:
ldxp w11, w9, [x0]
csel w9, w9, w10, eq
movk w10, 1692, 16
umull x10, w9, w10
lsr x10, x10, 32
sub w11, w9, w10
add w10, w10, w11, lsr 1
mov x8, x0
mov x11, -62237
lsr w10, w10, 16
movk x11, 65534, 16
madd x9, x10, x11, x9
mul x10, x10, x12
cmp x9, 0
mov w11, 16807
madd x9, x9, x11, x10
mov w10, 2147483647
add w10, w9, w10
csel w9, w10, w9, lt
and w0, w9, 2147483647
str w9, [x8]
bic w11, w12, w0, 0