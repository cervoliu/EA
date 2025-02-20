wcpncpy:
sub sp, sp, #0x30
str x0, [sp, #40]
str x1, [sp, #32]
str x2, [sp, #24]
str xzr, [sp, #16]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp4
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #24]
subs x8, x8, #0x1
str x8, [sp, #24]
ldr x8, [sp, #32]
add x9, x8, #0x4
str x9, [sp, #32]
ldr w8, [x8]
ldr x9, [sp, #40]
add x10, x9, #0x4
str x10, [sp, #40]
str w8, [x9]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #40]
subs x8, x8, #0x4
str x8, [sp, #16]
b .Ltmp4
.Ltmp3:
b .Ltmp0
.Ltmp4:
b .Ltmp5
.Ltmp5:
ldr x8, [sp, #24]
subs x9, x8, #0x1
str x9, [sp, #24]
subs x8, x8, #0x0
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #40]
add x9, x8, #0x4
str x9, [sp, #40]
str wzr, [x8]
b .Ltmp5
.Ltmp7:
ldr x8, [sp, #16]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp9
b .Ltmp8
.Ltmp8:
ldr x8, [sp, #16]
str x8, [sp, #8]
b .Ltmp10
.Ltmp9:
ldr x8, [sp, #40]
str x8, [sp, #8]
b .Ltmp10
.Ltmp10:
ldr x0, [sp, #8]
add sp, sp, #0x30
ret