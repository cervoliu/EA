__exp10:
.Ltmp0:
sub sp, sp, #0x30
stp x29, x30, [sp, #32]
add x29, sp, #0x20
stur w0, [x29, #-12]
ldur w8, [x29, #-12]
subs x8, x8, #0x5
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldur w8, [x29, #-12]
mov w9, w8
adrp x8, .Ltmp0
add x8, x8, #0x0
ldr x8, [x8, x9, lsl #3]
stur x8, [x29, #-8]
b .Ltmp5
.Ltmp2:
ldur w8, [x29, #-12]
ands w8, w8, #0x1
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldur w8, [x29, #-12]
subs w0, w8, #0x1
bl .Ltmp0
fmov d1, d0
fmov d0, #1.000000000000000000e+01
fmul d0, d0, d1
stur d0, [x29, #-8]
b .Ltmp5
.Ltmp4:
ldur w8, [x29, #-12]
mov w9, #0x2 // #2
udiv w0, w8, w9
bl .Ltmp0
str d0, [sp, #8]
ldr d0, [sp, #8]
ldr d1, [sp, #8]
fmul d0, d0, d1
stur d0, [x29, #-8]
b .Ltmp5
.Ltmp5:
ldur d0, [x29, #-8]
ldp x29, x30, [sp, #32]
add sp, sp, #0x30
ret