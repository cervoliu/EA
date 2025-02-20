rand_r:
ldr w3, [x0]
cbz x3, .Ltmp1
mov x2, #0xfb79 // #64377
movk x2, #0x1fe3, lsl #16
movk x2, #0x5af, lsl #32
movk x2, #0x41a7, lsl #48
smulh x2, x3, x2
asr x2, x2, #15
mov x1, #0xffffffffffff0ce3 // #-62237
movk x1, #0xfffe, lsl #16
madd x1, x2, x1, x3
mov x3, #0xfffffffffffff4ec // #-2836
mul x2, x2, x3
mov x3, #0x41a7 // #16807
madd x1, x1, x3, x2
mov x2, #0x7fffffff // #2147483647
add x2, x1, x2
cmp x1, #0x0
csel x1, x2, x1, lt // lt = tstop
.Ltmp0:
str w1, [x0]
and w0, w1, #0x7fffffff
ret
.Ltmp1:
mov x1, #0xb767 // #46951
movk x1, #0x2ae1, lsl #16
b .Ltmp0