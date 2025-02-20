wcslcpy:
sub sp, sp, #0x30
str x0, [sp, #40]
str x1, [sp, #32]
str x2, [sp, #24]
ldr x8, [sp, #32]
str x8, [sp, #16]
ldr x8, [sp, #24]
str x8, [sp, #8]
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp0
.Ltmp0:
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #8]
subs x8, x8, #0x1
str x8, [sp, #8]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp5
b .Ltmp2
.Ltmp2:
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
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
b .Ltmp5
.Ltmp4:
b .Ltmp1
.Ltmp5:
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp13
b .Ltmp7
.Ltmp7:
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp9
b .Ltmp8
.Ltmp8:
ldr x8, [sp, #40]
str wzr, [x8]
b .Ltmp9
.Ltmp9:
b .Ltmp10
.Ltmp10:
ldr x8, [sp, #32]
add x9, x8, #0x4
str x9, [sp, #32]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp12
b .Ltmp11
.Ltmp11:
b .Ltmp10
.Ltmp12:
b .Ltmp13
.Ltmp13:
ldr x8, [sp, #32]
ldr x9, [sp, #16]
subs x8, x8, x9
mov x9, #0x4 // #4
sdiv x8, x8, x9
subs x0, x8, #0x1
add sp, sp, #0x30
ret