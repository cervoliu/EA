wcscat:
sub sp, sp, #0x30
str x0, [sp, #40]
str x1, [sp, #32]
ldr x8, [sp, #40]
str x8, [sp, #24]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #24]
add x8, x8, #0x4
str x8, [sp, #24]
b .Ltmp0
.Ltmp2:
ldr x8, [sp, #24]
str x8, [sp, #16]
ldr x8, [sp, #32]
str x8, [sp, #8]
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #8]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #8]
add x9, x8, #0x4
str x9, [sp, #8]
ldr w8, [x8]
ldr x9, [sp, #16]
add x10, x9, #0x4
str x10, [sp, #16]
str w8, [x9]
b .Ltmp3
.Ltmp5:
ldr x8, [sp, #16]
str wzr, [x8]
ldr x0, [sp, #40]
add sp, sp, #0x30
ret