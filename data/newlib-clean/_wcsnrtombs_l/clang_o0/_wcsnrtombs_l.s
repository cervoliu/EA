_wcsnrtombs_l:
sub sp, sp, #0x90
stp x29, x30, [sp, #128]
add x29, sp, #0x80
stur x0, [x29, #-16]
stur x1, [x29, #-24]
stur x2, [x29, #-32]
stur x3, [x29, #-40]
stur x4, [x29, #-48]
stur x5, [x29, #-56]
str x6, [sp, #64]
ldur x8, [x29, #-24]
str x8, [sp, #56]
ldur x8, [x29, #-24]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
mov x8, #0xffffffffffffffff // #-1
stur x8, [x29, #-48]
b .Ltmp1
.Ltmp1:
str xzr, [sp, #24]
ldur x8, [x29, #-32]
ldr x8, [x8]
str x8, [sp, #32]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #24]
ldur x9, [x29, #-48]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
mov w9, #0x0 // #0
str w9, [sp, #4]
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldur x8, [x29, #-40]
subs x9, x8, #0x1
stur x9, [x29, #-40]
subs x8, x8, #0x0
cset w8, hi // hi = pmore
str w8, [sp, #4]
b .Ltmp4
.Ltmp4:
ldr w8, [sp, #4]
tbz w8, #0, .Ltmp21
b .Ltmp5
.Ltmp5:
ldur x8, [x29, #-56]
ldr w8, [x8]
str w8, [sp, #16]
ldur x8, [x29, #-56]
ldr w8, [x8, #4]
str w8, [sp, #12]
ldr x8, [sp, #64]
ldr x8, [x8, #224]
ldur x0, [x29, #-16]
ldr x9, [sp, #32]
ldr w2, [x9]
ldur x3, [x29, #-56]
add x1, sp, #0x2e
blr x8
str w0, [sp, #8]
ldr w8, [sp, #8]
adds w8, w8, #0x1
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
ldur x9, [x29, #-16]
mov w8, #0x8a // #138
str w8, [x9]
ldur x8, [x29, #-56]
str wzr, [x8]
mov x8, #0xffffffffffffffff // #-1
stur x8, [x29, #-8]
b .Ltmp22
.Ltmp7:
ldr x8, [sp, #24]
ldrsw x9, [sp, #8]
add x8, x8, x9
ldur x9, [x29, #-48]
subs x8, x8, x9
cset w8, hi // hi = pmore
tbnz w8, #0, .Ltmp19
b .Ltmp8
.Ltmp8:
ldrsw x9, [sp, #8]
ldr x8, [sp, #24]
add x8, x8, x9
str x8, [sp, #24]
ldur x8, [x29, #-24]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp14
b .Ltmp9
.Ltmp9:
str wzr, [sp, #20]
b .Ltmp10
.Ltmp10:
ldr w8, [sp, #20]
ldr w9, [sp, #8]
subs w8, w8, w9
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp13
b .Ltmp11
.Ltmp11:
ldrsw x9, [sp, #20]
add x8, sp, #0x2e
add x8, x8, x9
ldrb w8, [x8]
ldr x9, [sp, #56]
add x10, x9, #0x1
str x10, [sp, #56]
strb w8, [x9]
b .Ltmp12
.Ltmp12:
ldr w8, [sp, #20]
add w8, w8, #0x1
str w8, [sp, #20]
b .Ltmp10
.Ltmp13:
ldur x9, [x29, #-32]
ldr x8, [x9]
add x8, x8, #0x4
str x8, [x9]
b .Ltmp14
.Ltmp14:
ldr x8, [sp, #32]
add x9, x8, #0x4
str x9, [sp, #32]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp18
b .Ltmp15
.Ltmp15:
ldur x8, [x29, #-24]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp17
b .Ltmp16
.Ltmp16:
ldur x8, [x29, #-32]
str xzr, [x8]
b .Ltmp17
.Ltmp17:
ldur x8, [x29, #-56]
str wzr, [x8]
ldr x8, [sp, #24]
subs x8, x8, #0x1
stur x8, [x29, #-8]
b .Ltmp22
.Ltmp18:
b .Ltmp20
.Ltmp19:
ldr w8, [sp, #16]
ldur x9, [x29, #-56]
str w8, [x9]
ldr w8, [sp, #12]
ldur x9, [x29, #-56]
str w8, [x9, #4]
stur xzr, [x29, #-48]
b .Ltmp20
.Ltmp20:
b .Ltmp2
.Ltmp21:
ldr x8, [sp, #24]
stur x8, [x29, #-8]
b .Ltmp22
.Ltmp22:
ldur x0, [x29, #-8]
ldp x29, x30, [sp, #128]
add sp, sp, #0x90
ret