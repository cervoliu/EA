imaxabs:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr x9, [sp, #8]
mov x8, xzr
subs x8, x8, x9
str x8, [sp]
b .Ltmp2
.Ltmp1:
ldr x8, [sp, #8]
str x8, [sp]
b .Ltmp2
.Ltmp2:
ldr x0, [sp]
add sp, sp, #0x10
ret