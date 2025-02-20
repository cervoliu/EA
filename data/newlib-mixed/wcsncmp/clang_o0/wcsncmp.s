wcsncmp:
sub sp, sp, #0x20
str x0, [sp, #16]
str x1, [sp, #8]
str x2, [sp]
ldr x8, [sp]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
str wzr, [sp, #28]
b .Ltmp9
.Ltmp1:
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #16]
ldr w8, [x8]
ldr x9, [sp, #8]
add x10, x9, #0x4
str x10, [sp, #8]
ldr w9, [x9]
subs w8, w8, w9
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #16]
ldr w8, [x8]
ldr x9, [sp, #8]
subs x10, x9, #0x4
str x10, [sp, #8]
ldur w9, [x9, #-4]
subs w8, w8, w9
str w8, [sp, #28]
b .Ltmp9
.Ltmp4:
ldr x8, [sp, #16]
add x9, x8, #0x4
str x9, [sp, #16]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp6
b .Ltmp5
.Ltmp5:
b .Ltmp8
.Ltmp6:
b .Ltmp7
.Ltmp7:
ldr x8, [sp]
subs x8, x8, #0x1
str x8, [sp]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp2
b .Ltmp8
.Ltmp8:
str wzr, [sp, #28]
b .Ltmp9
.Ltmp9:
ldr w0, [sp, #28]
add sp, sp, #0x20
ret