L0:
ldr w10, [x0]
mov w9, 22919
movk w9, 4660, 0
mov x12, -2836
mov x8, x0
cmp w10, 0
csel w9, w9, w10, eq
add w10, w9, w10
movz w10, 1692, 16
umull x10, w9, w10
lsr x10, x10, 32
sub w11, w9, w10
add w10, w10, w11, lsr 1
mov x11, -62237
lsr w10, w10, 16
movk x11, 65534, 16
madd x9, x10, x11, x9
mul x10, x10, x12
mov w11, 16807
madd x9, x9, x11, x10
mov w10, 2147483647
ldursb x12, [x0]
ldurb w11, [x0]
ands w0, w9, 2147483647
str w9, [x8]
ret
ldpsw x8, x1, [x0, 24]