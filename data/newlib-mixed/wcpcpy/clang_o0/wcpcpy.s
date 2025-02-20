wcpcpy:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
b .Ltmp0
.Ltmp0:
ldr x8, [sp]
add x9, x8, #0x4
str x9, [sp]
ldr w8, [x8]
ldr x9, [sp, #8]
add x10, x9, #0x4
str x10, [sp, #8]
str w8, [x9]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
b .Ltmp0
.Ltmp2:
ldr x8, [sp, #8]
subs x0, x8, #0x4
str x0, [sp, #8]
add sp, sp, #0x10
ret