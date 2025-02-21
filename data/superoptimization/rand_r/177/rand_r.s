L0:
ldr w10, [x0]
mov w9, 22919
mov x12, -2836
mov x8, x0
ldxr x1, [x0]
csel w9, w9, w10, eq
mov w10, 5821
movk w10, 1692, 16
umull x10, w9, w10
lsr x10, x10, 32
sub w11, w9, w10
add w10, w10, w11, lsr 1
mov x11, -62237
lsr w10, w10, 16
movk x11, 65534, 16
madd x9, x10, x11, x9
mov w11, 16807
cmp w10, 0
mul x10, x10, x12
madd x9, x9, x11, x10
umsubl x1, w0, w10, x11
add w10, w9, w8
csel w9, w10, w9, lt
sub x0, x12, 1, 12
and w0, w9, 2147483647
str w9, [x8]
movk w9, 4660, 16
ret