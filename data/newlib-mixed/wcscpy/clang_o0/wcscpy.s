wcscpy:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
ldr x8, [sp, #24]
str wzr, [x8]
ldr x8, [sp, #24]
str x8, [sp, #8]
ldr x8, [sp, #16]
str x8, [sp]
b .Ltmp0
.Ltmp0:
ldr x8, [sp]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr x8, [sp]
add x9, x8, #0x4
str x9, [sp]
ldr w8, [x8]
ldr x9, [sp, #8]
add x10, x9, #0x4
str x10, [sp, #8]
str w8, [x9]
b .Ltmp0
.Ltmp2:
ldr x8, [sp, #8]
str wzr, [x8]
ldr x0, [sp, #24]
add sp, sp, #0x20
ret