wcspbrk:
sub sp, sp, #0x30
str x0, [sp, #32]
str x1, [sp, #24]
ldr x8, [sp, #32]
str x8, [sp, #16]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #16]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp7
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #24]
str x8, [sp, #8]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #8]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #16]
ldr w8, [x8]
ldr x9, [sp, #8]
ldr w9, [x9]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #16]
str x8, [sp, #40]
b .Ltmp8
.Ltmp5:
ldr x8, [sp, #8]
add x8, x8, #0x4
str x8, [sp, #8]
b .Ltmp2
.Ltmp6:
ldr x8, [sp, #16]
add x8, x8, #0x4
str x8, [sp, #16]
b .Ltmp0
.Ltmp7:
str xzr, [sp, #40]
b .Ltmp8
.Ltmp8:
ldr x0, [sp, #40]
add sp, sp, #0x30
ret