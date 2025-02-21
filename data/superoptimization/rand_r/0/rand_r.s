rand_r:
ldr w10, [x0]
mov w9, #0x5987 // #22919
movk w9, #0x1234, lsl #16
mov x12, #0xfffffffffffff4ec // #-2836
mov x8, x0
cmp w10, #0x0
csel w9, w9, w10, eq // eq = none
mov w10, #0x16bd // #5821
movk w10, #0x69c, lsl #16
umull x10, w9, w10
lsr x10, x10, #32
sub w11, w9, w10
add w10, w10, w11, lsr #1
mov x11, #0xffffffffffff0ce3 // #-62237
lsr w10, w10, #16
movk x11, #0xfffe, lsl #16
madd x9, x10, x11, x9
mov w11, #0x41a7 // #16807
mul x10, x10, x12
madd x9, x9, x11, x10
mov w10, #0x7fffffff // #2147483647
add w10, w9, w10
cmp x9, #0x0
csel w9, w10, w9, lt // lt = tstop
and w0, w9, #0x7fffffff
str w9, [x8]
ret