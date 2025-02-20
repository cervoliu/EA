a64l:
.Ltmp0:
sub sp, sp, #0x40
str x0, [sp, #48]
str xzr, [sp, #16]
ldr x8, [sp, #48]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
str xzr, [sp, #56]
b .Ltmp17
.Ltmp2:
ldr x8, [sp, #48]
str x8, [sp, #40]
str wzr, [sp, #32]
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #32]
subs w8, w8, #0x6
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp8
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #40]
ldrb w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
ldr x8, [sp, #40]
add x8, x8, #0x1
str x8, [sp, #40]
b .Ltmp6
.Ltmp6:
b .Ltmp7
.Ltmp7:
ldr w8, [sp, #32]
add w8, w8, #0x1
str w8, [sp, #32]
b .Ltmp3
.Ltmp8:
b .Ltmp9
.Ltmp9:
ldr x8, [sp, #40]
ldr x9, [sp, #48]
subs x8, x8, x9
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp14
b .Ltmp10
.Ltmp10:
ldr x8, [sp, #40]
subs x8, x8, #0x1
mov x9, x8
str x9, [sp, #40]
ldrb w8, [x8]
strb w8, [sp, #39]
ldrb w8, [sp, #39]
subs w8, w8, #0x2f
str x8, [sp, #8]
subs x8, x8, #0x4b
cset w8, hi // hi = pmore
tbnz w8, #0, .Ltmp12
ldr x11, [sp, #8]
adrp x10, .Ltmp0
add x10, x10, #0x0
.Ltmp11:
adr x8, .Ltmp11
ldrsw x9, [x10, x11, lsl #2]
add x8, x8, x9
br x8
mov w8, #0x1 // #1
str w8, [sp, #28]
b .Ltmp13
ldrb w8, [sp, #39]
subs w8, w8, #0x30
add w8, w8, #0x2
str w8, [sp, #28]
b .Ltmp13
ldrb w8, [sp, #39]
subs w8, w8, #0x41
add w8, w8, #0xc
str w8, [sp, #28]
b .Ltmp13
ldrb w8, [sp, #39]
subs w8, w8, #0x61
add w8, w8, #0x26
str w8, [sp, #28]
b .Ltmp13
.Ltmp12:
str wzr, [sp, #28]
b .Ltmp13
.Ltmp13:
ldr x9, [sp, #16]
ldrsw x8, [sp, #28]
add x8, x8, x9, lsl #6
str x8, [sp, #16]
b .Ltmp9
.Ltmp14:
ldr x8, [sp, #16]
ands x8, x8, #0x80000000
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp16
b .Ltmp15
.Ltmp15:
ldr x9, [sp, #16]
mov x8, #0xffffffff00000000 // #-4294967296
add x8, x8, x9
str x8, [sp, #56]
b .Ltmp17
.Ltmp16:
ldr x8, [sp, #16]
str x8, [sp, #56]
b .Ltmp17
.Ltmp17:
ldr x0, [sp, #56]
add sp, sp, #0x40
ret