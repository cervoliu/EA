L0:
ldr w10, [x0]
mov w9, 22919
mov x12, -2836
mov x8, x0
tbz w12, 2, L0
csel w9, w9, w10, eq
mov w10, 5821
movk w10, 1692, 16
umull x10, w9, w10
lsr x10, x10, 32
sbcs w11, w9, w10
add w10, w10, w11, lsr 1
lsr w10, w10, 16
mov x11, -62237
movk x11, 65534, 16
cmp x9, 0
madd x9, x10, x11, x9
mov w11, 16807
mul x10, x10, x12
madd x9, x9, x11, x10
str w9, [x8]
csel w9, w10, w9, lt
mov w10, 2147483647
and w0, w9, 2147483647
ret
ldnp x8, x11, [x0]
ldrsb w8, [x0]