wcstombs:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str wzr, [sp, #4]
ldr x8, [sp, #8]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp6
b .Ltmp0
.Ltmp0:
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #16]
add x9, x8, #0x4
str x9, [sp, #16]
ldr w8, [x8]
ldr x9, [sp, #24]
add x10, x9, #0x1
str x10, [sp, #24]
strb w8, [x9]
ands w8, w8, #0xff
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
b .Ltmp5
.Ltmp3:
ldr w8, [sp, #4]
add w8, w8, #0x1
str w8, [sp, #4]
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #8]
subs x8, x8, #0x1
str x8, [sp, #8]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp5
.Ltmp5:
b .Ltmp6
.Ltmp6:
ldrsw x0, [sp, #4]
add sp, sp, #0x20
ret