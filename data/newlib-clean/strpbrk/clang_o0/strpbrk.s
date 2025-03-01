strpbrk:
sub sp, sp, #0x20
str x0, [sp, #16]
str x1, [sp, #8]
ldr x8, [sp, #8]
str x8, [sp]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #16]
ldrb w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp8
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #8]
str x8, [sp]
b .Ltmp2
.Ltmp2:
ldr x8, [sp]
ldrb w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp7
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #16]
ldrb w8, [x8]
ldr x9, [sp]
ldrb w9, [x9]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #16]
str x8, [sp, #24]
b .Ltmp9
.Ltmp5:
b .Ltmp6
.Ltmp6:
ldr x8, [sp]
add x8, x8, #0x1
str x8, [sp]
b .Ltmp2
.Ltmp7:
ldr x8, [sp, #16]
add x8, x8, #0x1
str x8, [sp, #16]
b .Ltmp0
.Ltmp8:
str xzr, [sp, #24]
b .Ltmp9
.Ltmp9:
ldr x0, [sp, #24]
add sp, sp, #0x20
ret