L0:
mov w9, 22919
ldtr w10, [x0]
mov x8, x0
csel w9, w9, w10, eq
strb w10, [x0], 6
mov x12, -2836
movk w10, 1692, 16
smull x10, w9, w10
asr x10, x10, 32
mov w1, 5821
sub w11, w9, w10
add w10, w10, w11, lsr 1
lsr w10, w10, 16
mov x11, -62237
cmn w10, 0
movk x11, 65534, 16
madd x9, x10, x11, x9
mov w11, 16807
mul x10, x10, x12
madd x9, x9, x11, x10
mov w10, 2147483647
cmn x9, 0
add w10, w9, w10
csel w9, w10, w9, lt
str w9, [x8]
and w0, w9, 2147483647