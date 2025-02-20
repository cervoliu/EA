wcstok:
sub sp, sp, #0x40
str x0, [sp, #48]
str x1, [sp, #40]
str x2, [sp, #32]
ldr x8, [sp, #48]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp2
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #32]
ldr x8, [x8]
mov x9, x8
str x9, [sp, #48]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
str xzr, [sp, #56]
b .Ltmp20
.Ltmp2:
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #48]
add x9, x8, #0x4
str x9, [sp, #48]
ldr w8, [x8]
str w8, [sp, #20]
ldr x8, [sp, #40]
str x8, [sp, #24]
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #24]
add x9, x8, #0x4
str x9, [sp, #24]
ldr w8, [x8]
str w8, [sp, #16]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp8
b .Ltmp5
.Ltmp5:
ldr w8, [sp, #20]
ldr w9, [sp, #16]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
b .Ltmp3
.Ltmp7:
b .Ltmp4
.Ltmp8:
ldr w8, [sp, #20]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp10
b .Ltmp9
.Ltmp9:
ldr x8, [sp, #32]
str xzr, [x8]
str xzr, [sp, #56]
b .Ltmp20
.Ltmp10:
ldr x8, [sp, #48]
subs x8, x8, #0x4
str x8, [sp, #8]
b .Ltmp11
.Ltmp11:
ldr x8, [sp, #48]
add x9, x8, #0x4
str x9, [sp, #48]
ldr w8, [x8]
str w8, [sp, #20]
ldr x8, [sp, #40]
str x8, [sp, #24]
b .Ltmp12
.Ltmp12:
ldr x8, [sp, #24]
add x9, x8, #0x4
str x9, [sp, #24]
ldr w8, [x8]
str w8, [sp, #16]
ldr w9, [sp, #20]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp17
b .Ltmp13
.Ltmp13:
ldr w8, [sp, #20]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp15
b .Ltmp14
.Ltmp14:
str xzr, [sp, #48]
b .Ltmp16
.Ltmp15:
ldr x8, [sp, #48]
stur wzr, [x8, #-4]
b .Ltmp16
.Ltmp16:
ldr x8, [sp, #48]
ldr x9, [sp, #32]
str x8, [x9]
ldr x8, [sp, #8]
str x8, [sp, #56]
b .Ltmp20
.Ltmp17:
b .Ltmp18
.Ltmp18:
ldr w8, [sp, #16]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp12
b .Ltmp19
.Ltmp19:
b .Ltmp11
.Ltmp20:
ldr x0, [sp, #56]
add sp, sp, #0x40
ret