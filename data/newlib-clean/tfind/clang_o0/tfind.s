tfind:
sub sp, sp, #0x50
stp x29, x30, [sp, #64]
add x29, sp, #0x40
stur x0, [x29, #-16]
stur x1, [x29, #-24]
str x2, [sp, #32]
ldur x8, [x29, #-24]
str x8, [sp, #24]
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
stur xzr, [x29, #-8]
b .Ltmp10
.Ltmp1:
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #24]
ldr x8, [x8]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp9
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #32]
ldur x0, [x29, #-16]
ldr x9, [sp, #24]
ldr x9, [x9]
ldr x1, [x9]
blr x8
str w0, [sp, #20]
subs w8, w0, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #24]
ldr x8, [x8]
stur x8, [x29, #-8]
b .Ltmp10
.Ltmp5:
ldr w8, [sp, #20]
subs w8, w8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #24]
ldr x8, [x8]
add x8, x8, #0x8
str x8, [sp, #8]
b .Ltmp8
.Ltmp7:
ldr x8, [sp, #24]
ldr x8, [x8]
add x8, x8, #0x10
str x8, [sp, #8]
b .Ltmp8
.Ltmp8:
ldr x8, [sp, #8]
str x8, [sp, #24]
b .Ltmp2
.Ltmp9:
stur xzr, [x29, #-8]
b .Ltmp10
.Ltmp10:
ldur x0, [x29, #-8]
ldp x29, x30, [sp, #64]
add sp, sp, #0x50
ret