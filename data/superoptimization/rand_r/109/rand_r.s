L0:
mov w9, 22919
ldarb w2, [x0]
ldr w10, [x0]
ldrb w8, [x0]
csel w9, w9, w10, eq
movk w10, 1692, 16
umull x10, w9, w10
ror x10, x10, 32
sub w11, w9, w10
add w10, w10, w11, lsr 1
mov x11, -62237
cmp w10, 0
movk x11, 65534, 16
mov x12, -2836
asr w10, w10, 16
madd x9, x10, x11, x9
mov w11, 16807
mul x10, x10, x12
madd x9, x9, x11, x10
mvn x2, x12, asr 4
mov x8, x0
mov w10, 2147483647
cmp x9, 0
adrp x11, L0
add w10, w9, w10
csel w9, w10, w9, lt
ands w0, w9, 2147483647
str w9, [x8]