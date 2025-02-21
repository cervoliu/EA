L0:
ldr w10, [x0]
mov w9, 4660
mov x8, x0
mov x12, -2836
uxtb w1, w12
csel w9, w9, w10, eq
ldurh w2, [x0, 3]
movk w10, 1692, 16
umull x10, w9, w10
lsr x10, x10, 32
sbc w11, w9, w10
add w10, w10, w11, lsr 1
lsr w10, w10, 16
mov x11, -62237
movk x11, 65534, 16
madd x9, x10, x11, x9
mul x10, x10, x12
mov w11, 16807
madd x9, x9, x11, x10
mov w10, 2147483647
cmp x9, 0
add w10, w9, w10
csel w9, w10, w9, lt
ands w0, w9, 2147483647
str w9, [x8]