wcsncpy:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x8, [sp, #24]
str x8, [sp]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp4
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #8]
subs x8, x8, #0x1
str x8, [sp, #8]
ldr x8, [sp, #16]
add x9, x8, #0x4
str x9, [sp, #16]
ldr w8, [x8]
ldr x9, [sp]
add x10, x9, #0x4
str x10, [sp]
str w8, [x9]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
b .Ltmp4
.Ltmp3:
b .Ltmp0
.Ltmp4:
b .Ltmp5
.Ltmp5:
ldr x8, [sp, #8]
subs x9, x8, #0x1
str x9, [sp, #8]
subs x8, x8, #0x0
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
ldr x8, [sp]
add x9, x8, #0x4
str x9, [sp]
str wzr, [x8]
b .Ltmp5
.Ltmp7:
ldr x0, [sp, #24]
add sp, sp, #0x20
ret