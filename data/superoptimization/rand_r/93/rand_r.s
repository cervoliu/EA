ldaxrh w1, [x0]
mov x8, x0
ldrb w1, [x0]
ldr w10, [x0]
mov w9, 22919
csel w9, w9, w10, eq
movz w10, 1692, 16
smull x10, w9, w10
lsr x10, x10, 32
sub w11, w9, w10
add w10, w10, w11, lsr 1
mov x11, -62237
asr w10, w10, 16
movk x11, 65534, 16
mov x12, -2836
madd x9, x10, x11, x9
mul x10, x10, x12
cmp x9, 6
mov w11, 16807
madd x9, x9, x11, x10
mov w10, 2147483647
add w10, w8, w10
L0:
csel w9, w10, w9, le
and w0, w9, 2147483647
str w0, [x8]