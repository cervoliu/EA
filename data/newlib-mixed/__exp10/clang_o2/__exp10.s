__exp10:
.Ltmp0:
stp x29, x30, [sp, #-16]!
mov x29, sp
cmp w0, #0x4
b.hi .Ltmp1  // b.pmore
adrp x8, .Ltmp0
add x8, x8, #0x0
ldr d0, [x8, w0, uxtw #3]
ldp x29, x30, [sp], #16
ret
.Ltmp1:
tbnz w0, #0, .Ltmp2
lsr w0, w0, #1
bl .Ltmp0
fmul d0, d0, d0
ldp x29, x30, [sp], #16
ret
.Ltmp2:
sub w0, w0, #0x1
bl .Ltmp0
fmov d1, #1.000000000000000000e+01
fmul d0, d0, d1
ldp x29, x30, [sp], #16
ret