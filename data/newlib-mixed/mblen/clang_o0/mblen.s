mblen:
sub sp, sp, #0x20
str x0, [sp, #16]
str x1, [sp, #8]
ldr x8, [sp, #16]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #16]
ldrb w8, [x8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
str wzr, [sp, #28]
b .Ltmp5
.Ltmp2:
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
mov w8, #0xffffffff // #-1
str w8, [sp, #28]
b .Ltmp5
.Ltmp4:
mov w8, #0x1 // #1
str w8, [sp, #28]
b .Ltmp5
.Ltmp5:
ldr w0, [sp, #28]
add sp, sp, #0x20
ret