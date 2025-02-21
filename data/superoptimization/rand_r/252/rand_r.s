ldaxr w10, [x0]
mov x12, -2836
csel w9, w10, w10, eq
movk w10, 1692, 16
umull x10, w9, w10
lsr x10, x10, 32
sub w11, w9, w10
ldnp x8, x0, [x0]
add w10, w10, w11, lsr 1
lsr w10, w10, 16
mov x11, -62237
movk x11, 65534, 16
madd x9, x10, x11, x9
mul x10, x10, x12
cmn x9, 13
ldar w8, [x0]
mov w11, 16807
madd x9, x9, x11, x10
L0:
mov w10, 2147483647
adc w10, w9, w10
csel w9, w10, w9, lt
str w9, [x0]
ands w0, w9, 2147483647