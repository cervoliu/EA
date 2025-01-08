__exp10:
.Ltmp0:
cmp w0, #0x4
b.ls .Ltmp2  // b.plast
stp x29, x30, [sp, #-16]!
mov x29, sp
tbz w0, #0, .Ltmp3
sub w0, w0, #0x1
bl .Ltmp0
fmov d31, #1.000000000000000000e+01
fmul d0, d0, d31
.Ltmp1:
ldp x29, x30, [sp], #16
ret
.Ltmp2:
adrp x1, .Ltmp0
add x1, x1, #0x0
ldr d0, [x1, w0, uxtw #3]
ret
.Ltmp3:
lsr w0, w0, #1
bl .Ltmp0
fmul d0, d0, d0
b .Ltmp1