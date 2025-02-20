strncat:
sub sp, sp, #0x30
str x0, [sp, #40]
str x1, [sp, #32]
str x2, [sp, #24]
ldr x8, [sp, #40]
str x8, [sp, #16]
ldr x8, [sp, #40]
ands x8, x8, #0x7
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp4
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #40]
str x8, [sp, #8]
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #8]
ldr x8, [x8]
mov x9, #0x101010101010101 // #72340172838076673
subs x8, x8, x9
ldr x9, [sp, #8]
ldr x9, [x9]
bic x8, x8, x9
ands x8, x8, #0x8080808080808080
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #8]
add x8, x8, #0x8
str x8, [sp, #8]
b .Ltmp1
.Ltmp3:
ldr x8, [sp, #8]
str x8, [sp, #40]
b .Ltmp4
.Ltmp4:
b .Ltmp5
.Ltmp5:
ldr x8, [sp, #40]
ldrb w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #40]
add x8, x8, #0x1
str x8, [sp, #40]
b .Ltmp5
.Ltmp7:
b .Ltmp8
.Ltmp8:
ldr x8, [sp, #24]
subs x9, x8, #0x1
str x9, [sp, #24]
subs x8, x8, #0x0
cset w8, eq // eq = none
mov w9, #0x0 // #0
str w9, [sp, #4]
tbnz w8, #0, .Ltmp10
b .Ltmp9
.Ltmp9:
ldr x8, [sp, #32]
add x9, x8, #0x1
str x9, [sp, #32]
ldrb w8, [x8]
ldr x9, [sp, #40]
add x10, x9, #0x1
str x10, [sp, #40]
strb w8, [x9]
subs w8, w8, #0x0
cset w8, ne // ne = any
str w8, [sp, #4]
b .Ltmp10
.Ltmp10:
ldr w8, [sp, #4]
tbz w8, #0, .Ltmp14
b .Ltmp11
.Ltmp11:
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp13
b .Ltmp12
.Ltmp12:
ldr x8, [sp, #40]
strb wzr, [x8]
b .Ltmp13
.Ltmp13:
b .Ltmp8
.Ltmp14:
ldr x0, [sp, #16]
add sp, sp, #0x30
ret