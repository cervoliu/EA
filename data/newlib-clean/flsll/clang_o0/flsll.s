flsll:
sub sp, sp, #0x10
str x0, [sp]
ldr x8, [sp]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
str wzr, [sp, #12]
b .Ltmp2
.Ltmp1:
ldr x8, [sp]
clz x8, x8
mov w9, w8
mov x8, #0x40 // #64
subs x8, x8, w9, sxtw
str w8, [sp, #12]
b .Ltmp2
.Ltmp2:
ldr w0, [sp, #12]
add sp, sp, #0x10
ret