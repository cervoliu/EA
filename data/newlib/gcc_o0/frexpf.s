frexpf:
sub sp, sp, #0x30
str s0, [sp, #12]
str x0, [sp]
ldr s31, [sp, #12]
str s31, [sp, #32]
ldr w0, [sp, #32]
str w0, [sp, #44]
ldr w0, [sp, #44]
and w0, w0, #0x7fffffff
str w0, [sp, #40]
ldr x0, [sp]
str wzr, [x0]
ldr w1, [sp, #40]
mov w0, #0x7f7fffff // #2139095039
cmp w1, w0
b.gt .Ltmp0
ldr w0, [sp, #40]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
.Ltmp0:
ldr s31, [sp, #12]
b .Ltmp3
.Ltmp1:
ldr w1, [sp, #40]
mov w0, #0x7fffff // #8388607
cmp w1, w0
b.gt .Ltmp2
movi v31.2s, #0x4c, lsl #24
ldr s30, [sp, #12]
fmul s31, s30, s31
str s31, [sp, #12]
ldr s31, [sp, #12]
str s31, [sp, #24]
ldr w0, [sp, #24]
str w0, [sp, #44]
ldr w0, [sp, #44]
and w0, w0, #0x7fffffff
str w0, [sp, #40]
ldr x0, [sp]
mov w1, #0xffffffe7 // #-25
str w1, [x0]
.Ltmp2:
ldr x0, [sp]
ldr w1, [x0]
ldr w0, [sp, #40]
asr w0, w0, #23
sub w0, w0, #0x7e
add w1, w1, w0
ldr x0, [sp]
str w1, [x0]
ldr w0, [sp, #44]
and w0, w0, #0x807fffff
orr w0, w0, #0x3f000000
str w0, [sp, #44]
ldr w0, [sp, #44]
str w0, [sp, #16]
ldr s31, [sp, #16]
str s31, [sp, #12]
ldr s31, [sp, #12]
.Ltmp3:
fmov s0, s31
add sp, sp, #0x30
ret