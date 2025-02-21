L0:
ldr w10, [x0]
mov w9, 22919
movk w9, 4660, 16
mov x12, -2836
cmp x9, 0
mov x8, x0
cmp w10, 0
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
mul x10, x10, x12
madd x9, x9, x11, x10
mov w10, 2147483647
add w10, w9, w10
str w9, [x8]
and w0, w9, 2147483647
csel w9, w10, w9, lt
ret
csinc w0, w0, w0, gt
stnp w10, w8, [x0]