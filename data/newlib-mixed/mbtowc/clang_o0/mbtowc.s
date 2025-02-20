mbtowc:
sub sp, sp, #0x20
str x0, [sp, #16]
str x1, [sp, #8]
str x2, [sp]
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
str wzr, [sp, #28]
b .Ltmp6
.Ltmp1:
ldr x8, [sp]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
mov w8, #0xffffffff // #-1
str w8, [sp, #28]
b .Ltmp6
.Ltmp3:
ldr x8, [sp, #16]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #8]
ldrb w8, [x8]
ldr x9, [sp, #16]
str w8, [x9]
b .Ltmp5
.Ltmp5:
ldr x8, [sp, #8]
ldrb w8, [x8]
subs w8, w8, #0x0
cset w8, ne // ne = any
and w8, w8, #0x1
str w8, [sp, #28]
b .Ltmp6
.Ltmp6:
ldr w0, [sp, #28]
add sp, sp, #0x20
ret