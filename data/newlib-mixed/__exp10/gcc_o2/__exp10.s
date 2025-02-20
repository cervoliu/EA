__exp10:
.Ltmp0:
cmp w0, #0x4
b.ls .Ltmp4  // b.plast
stp x29, x30, [sp, #-16]!
mov x29, sp
tbz w0, #0, .Ltmp3
sub w1, w0, #0x1
cmp w0, #0x5
b.eq .Ltmp9  // b.none
lsr w0, w1, #1
cmp w1, #0x9
b.ls .Ltmp7  // b.plast
tbz w0, #0, .Ltmp10
sub w0, w0, #0x1
bl .Ltmp0
fmov d31, #1.000000000000000000e+01
fmul d0, d0, d31
.Ltmp1:
fmul d0, d0, d0
fmov d31, #1.000000000000000000e+01
fmul d0, d0, d31
.Ltmp2:
ldp x29, x30, [sp], #16
ret
.Ltmp3:
lsr w1, w0, #1
cmp w0, #0x9
b.ls .Ltmp8  // b.plast
tbz w1, #0, .Ltmp5
sub w0, w1, #0x1
cmp w1, #0x5
b.eq .Ltmp13  // b.none
lsr w0, w0, #1
bl .Ltmp0
fmul d0, d0, d0
fmov d31, #1.000000000000000000e+01
fmul d0, d0, d31
fmul d0, d0, d0
b .Ltmp2
.Ltmp4:
adrp x1, .Ltmp0
add x1, x1, #0x0
ldr d0, [x1, w0, uxtw #3]
ret
.Ltmp5:
lsr w1, w0, #2
cmp w0, #0x13
b.ls .Ltmp12  // b.plast
tbnz w1, #0, .Ltmp11
lsr w0, w0, #3
bl .Ltmp0
fmul d0, d0, d0
.Ltmp6:
fmul d0, d0, d0
ldp x29, x30, [sp], #16
fmul d0, d0, d0
ret
.Ltmp7:
adrp x1, .Ltmp0
add x1, x1, #0x0
ldr d0, [x1, x0, lsl #3]
b .Ltmp1
.Ltmp8:
adrp x0, .Ltmp0
add x0, x0, #0x0
ldp x29, x30, [sp], #16
ldr d0, [x0, x1, lsl #3]
fmul d0, d0, d0
ret
.Ltmp9:
mov x0, #0x6a0000000000 // #116548232544256
movk x0, #0x40f8, lsl #48
fmov d0, x0
ldp x29, x30, [sp], #16
ret
.Ltmp10:
lsr w0, w1, #2
bl .Ltmp0
fmul d0, d0, d0
b .Ltmp1
.Ltmp11:
sub w0, w1, #0x1
bl .Ltmp0
fmov d31, #1.000000000000000000e+01
fmul d0, d0, d31
b .Ltmp6
.Ltmp12:
adrp x0, .Ltmp0
add x0, x0, #0x0
ldr d0, [x0, x1, lsl #3]
b .Ltmp6
.Ltmp13:
adrp x0, .Ltmp0
ldr d0, [x0]
b .Ltmp2