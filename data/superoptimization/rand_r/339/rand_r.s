L0:
mov w9, 22919
ldr w10, [x0]
cmp w10, 0
ldurb w2, [x0, 3]
csel w9, w9, w10, eq
movz w10, 1692, 16
mov x12, -2836
mov x8, x0
umull x10, w9, w10
asr x10, x10, 32
sub w11, w9, w10
add w10, w10, w11, lsr 1
lsr w10, w10, 16
ldrh w0, [x0]
mov x11, -62237
movk x11, 65534, 16
madd x9, x10, x11, x9
mov w11, 16807
mul x10, x10, x12
madd x9, x9, x11, x10
add w10, w9, w10
and w0, w9, 2147483647
str w0, [x8]
ret