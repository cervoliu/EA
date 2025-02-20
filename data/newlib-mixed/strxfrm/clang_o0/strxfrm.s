strxfrm:
sub sp, sp, #0x30
str x0, [sp, #32]
str x1, [sp, #24]
str x2, [sp, #16]
str xzr, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #16]
subs x9, x8, #0x1
str x9, [sp, #16]
subs x8, x8, #0x0
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp5
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #24]
add x9, x8, #0x1
str x9, [sp, #24]
ldrb w8, [x8]
ldr x9, [sp, #32]
add x10, x9, #0x1
str x10, [sp, #32]
strb w8, [x9]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #8]
add x8, x8, #0x1
str x8, [sp, #8]
b .Ltmp4
.Ltmp3:
ldr x8, [sp, #8]
str x8, [sp, #40]
b .Ltmp9
.Ltmp4:
b .Ltmp0
.Ltmp5:
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #24]
ldrb w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp8
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #24]
add x8, x8, #0x1
str x8, [sp, #24]
ldr x8, [sp, #8]
add x8, x8, #0x1
str x8, [sp, #8]
b .Ltmp6
.Ltmp8:
ldr x8, [sp, #8]
str x8, [sp, #40]
b .Ltmp9
.Ltmp9:
ldr x0, [sp, #40]
add sp, sp, #0x30
ret