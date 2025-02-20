mbsinit:
sub sp, sp, #0x10
str x0, [sp]
ldr x8, [sp]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr x8, [sp]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
mov w8, #0x1 // #1
str w8, [sp, #12]
b .Ltmp3
.Ltmp2:
str wzr, [sp, #12]
b .Ltmp3
.Ltmp3:
ldr w0, [sp, #12]
add sp, sp, #0x10
ret