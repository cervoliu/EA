bsearch:
sub sp, sp, #0x70
stp x29, x30, [sp, #96]
add x29, sp, #0x60
stur x0, [x29, #-16]
stur x1, [x29, #-24]
stur x2, [x29, #-32]
stur x3, [x29, #-40]
str x4, [sp, #48]
str xzr, [sp, #32]
ldur x8, [x29, #-32]
str x8, [sp, #24]
ldur x8, [x29, #-32]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldur x8, [x29, #-40]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
stur xzr, [x29, #-8]
b .Ltmp12
.Ltmp2:
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #32]
ldr x9, [sp, #24]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp11
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #32]
ldr x9, [sp, #24]
add x8, x8, x9
mov x9, #0x2 // #2
udiv x8, x8, x9
str x8, [sp, #16]
ldur x8, [x29, #-24]
ldr x9, [sp, #16]
ldur x10, [x29, #-40]
mul x9, x9, x10
add x8, x8, x9
str x8, [sp, #40]
ldr x8, [sp, #48]
ldur x0, [x29, #-16]
ldr x1, [sp, #40]
blr x8
str w0, [sp, #12]
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
ldr x8, [sp, #16]
str x8, [sp, #24]
b .Ltmp10
.Ltmp6:
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, le
tbnz w8, #0, .Ltmp8
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #16]
add x8, x8, #0x1
str x8, [sp, #32]
b .Ltmp9
.Ltmp8:
ldr x8, [sp, #40]
stur x8, [x29, #-8]
b .Ltmp12
.Ltmp9:
b .Ltmp10
.Ltmp10:
b .Ltmp3
.Ltmp11:
stur xzr, [x29, #-8]
b .Ltmp12
.Ltmp12:
ldur x0, [x29, #-8]
ldp x29, x30, [sp, #96]
add sp, sp, #0x70
ret