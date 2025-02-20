__strtok_r:
sub sp, sp, #0x40
str x0, [sp, #48]
str x1, [sp, #40]
str x2, [sp, #32]
str w3, [sp, #28]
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
b .Ltmp22
.Ltmp2:
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #48]
add x9, x8, #0x1
str x9, [sp, #48]
ldrb w8, [x8]
str w8, [sp, #12]
ldr x8, [sp, #40]
str x8, [sp, #16]
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #16]
add x9, x8, #0x1
str x9, [sp, #16]
ldrb w8, [x8]
str w8, [sp, #8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp10
b .Ltmp5
.Ltmp5:
ldr w8, [sp, #12]
ldr w9, [sp, #8]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp9
b .Ltmp6
.Ltmp6:
ldr w8, [sp, #28]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp8
b .Ltmp7
.Ltmp7:
b .Ltmp3
.Ltmp8:
ldr x8, [sp, #48]
ldr x9, [sp, #32]
str x8, [x9]
ldr x8, [sp, #48]
subs x8, x8, #0x1
strb wzr, [x8]
ldr x8, [sp, #48]
subs x8, x8, #0x1
str x8, [sp, #56]
b .Ltmp22
.Ltmp9:
b .Ltmp4
.Ltmp10:
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp12
b .Ltmp11
.Ltmp11:
ldr x8, [sp, #32]
str xzr, [x8]
str xzr, [sp, #56]
b .Ltmp22
.Ltmp12:
ldr x8, [sp, #48]
subs x8, x8, #0x1
str x8, [sp]
b .Ltmp13
.Ltmp13:
ldr x8, [sp, #48]
add x9, x8, #0x1
str x9, [sp, #48]
ldrb w8, [x8]
str w8, [sp, #12]
ldr x8, [sp, #40]
str x8, [sp, #16]
b .Ltmp14
.Ltmp14:
ldr x8, [sp, #16]
add x9, x8, #0x1
str x9, [sp, #16]
ldrb w8, [x8]
str w8, [sp, #8]
ldr w9, [sp, #12]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp19
b .Ltmp15
.Ltmp15:
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp17
b .Ltmp16
.Ltmp16:
str xzr, [sp, #48]
b .Ltmp18
.Ltmp17:
ldr x8, [sp, #48]
subs x8, x8, #0x1
strb wzr, [x8]
b .Ltmp18
.Ltmp18:
ldr x8, [sp, #48]
ldr x9, [sp, #32]
str x8, [x9]
ldr x8, [sp]
str x8, [sp, #56]
b .Ltmp22
.Ltmp19:
b .Ltmp20
.Ltmp20:
ldr w8, [sp, #8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp14
b .Ltmp21
.Ltmp21:
b .Ltmp13
.Ltmp22:
ldr x0, [sp, #56]
add sp, sp, #0x40
ret