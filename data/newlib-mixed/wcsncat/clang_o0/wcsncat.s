wcsncat:
sub sp, sp, #0x40
str x0, [sp, #56]
str x1, [sp, #48]
str x2, [sp, #40]
ldr x8, [sp, #56]
str x8, [sp, #32]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #32]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #32]
add x8, x8, #0x4
str x8, [sp, #32]
b .Ltmp0
.Ltmp2:
ldr x8, [sp, #32]
str x8, [sp, #24]
ldr x8, [sp, #48]
str x8, [sp, #16]
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #16]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
mov w9, #0x0 // #0
str w9, [sp, #12]
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #40]
subs x8, x8, #0x0
cset w8, ne // ne = any
str w8, [sp, #12]
b .Ltmp5
.Ltmp5:
ldr w8, [sp, #12]
tbz w8, #0, .Ltmp7
b .Ltmp6
.Ltmp6:
ldr x8, [sp, #16]
add x9, x8, #0x4
str x9, [sp, #16]
ldr w8, [x8]
ldr x9, [sp, #24]
add x10, x9, #0x4
str x10, [sp, #24]
str w8, [x9]
ldr x8, [sp, #40]
subs x8, x8, #0x1
str x8, [sp, #40]
b .Ltmp3
.Ltmp7:
ldr x8, [sp, #24]
str wzr, [x8]
ldr x0, [sp, #56]
add sp, sp, #0x40
ret