__exp10:
.Ltmp0:
stp x29, x30, [sp, #-48]!
mov x29, sp
str w0, [sp, #28]
ldr w0, [sp, #28]
cmp w0, #0x4
b.hi .Ltmp1  // b.pmore
adrp x0, .Ltmp0
add x0, x0, #0x0
ldr w1, [sp, #28]
ldr d31, [x0, x1, lsl #3]
b .Ltmp3
.Ltmp1:
ldr w0, [sp, #28]
and w0, w0, #0x1
cmp w0, #0x0
b.eq .Ltmp2  // b.none
ldr w0, [sp, #28]
sub w0, w0, #0x1
bl .Ltmp0
fmov d30, d0
fmov d31, #1.000000000000000000e+01
fmul d31, d30, d31
b .Ltmp3
.Ltmp2:
ldr w0, [sp, #28]
lsr w0, w0, #1
bl .Ltmp0
str d0, [sp, #40]
ldr d31, [sp, #40]
fmul d31, d31, d31
.Ltmp3:
fmov d0, d31
ldp x29, x30, [sp], #48
ret