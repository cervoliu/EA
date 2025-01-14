frexp:
sub sp, sp, #0x40
str d0, [sp, #8]
str x0, [sp]
ldr d31, [sp, #8]
str d31, [sp, #40]
ldr w0, [sp, #44]
str w0, [sp, #60]
ldr w0, [sp, #40]
str w0, [sp, #52]
ldr w0, [sp, #60]
and w0, w0, #0x7fffffff
str w0, [sp, #56]
ldr x0, [sp]
str wzr, [x0]
ldr w1, [sp, #56]
mov w0, #0x7fefffff // #2146435071
cmp w1, w0
b.gt .Ltmp0
ldr w1, [sp, #56]
ldr w0, [sp, #52]
orr w0, w1, w0
cmp w0, #0x0
b.ne .Ltmp1  // b.any
.Ltmp0:
ldr d31, [sp, #8]
b .Ltmp3
.Ltmp1:
ldr w1, [sp, #56]
mov w0, #0xfffff // #1048575
cmp w1, w0
b.gt .Ltmp2
mov x0, #0x4350000000000000 // #4850376798678024192
fmov d30, x0
ldr d31, [sp, #8]
fmul d31, d31, d30
str d31, [sp, #8]
ldr d31, [sp, #8]
str d31, [sp, #32]
ldr w0, [sp, #36]
str w0, [sp, #60]
ldr w0, [sp, #60]
and w0, w0, #0x7fffffff
str w0, [sp, #56]
ldr x0, [sp]
mov w1, #0xffffffca // #-54
str w1, [x0]
.Ltmp2:
ldr x0, [sp]
ldr w1, [x0]
ldr w0, [sp, #56]
asr w0, w0, #20
sub w0, w0, #0x3fe
add w1, w1, w0
ldr x0, [sp]
str w1, [x0]
ldr w0, [sp, #60]
and w0, w0, #0x800fffff
orr w0, w0, #0x3fe00000
str w0, [sp, #60]
ldr d31, [sp, #8]
str d31, [sp, #24]
ldr w0, [sp, #60]
str w0, [sp, #28]
ldr d31, [sp, #24]
str d31, [sp, #8]
ldr d31, [sp, #8]
.Ltmp3:
fmov d0, d31
add sp, sp, #0x40
ret