_Bfree:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
ldr x8, [sp]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #8]
ldr x8, [x8, #104]
ldr x9, [sp]
ldrsw x9, [x9, #8]
ldr x8, [x8, x9, lsl #3]
ldr x9, [sp]
str x8, [x9]
ldr x8, [sp]
ldr x9, [sp, #8]
ldr x9, [x9, #104]
ldr x10, [sp]
ldrsw x10, [x10, #8]
str x8, [x9, x10, lsl #3]
b .Ltmp1
.Ltmp1:
add sp, sp, #0x10
ret