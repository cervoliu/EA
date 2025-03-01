wcslen:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x8, [sp, #8]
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
add x8, x8, #0x4
str x8, [sp]
b .Ltmp0
.Ltmp2:
ldr x8, [sp]
ldr x9, [sp, #8]
subs x8, x8, x9
mov x9, #0x4 // #4
sdiv x0, x8, x9
add sp, sp, #0x10
ret