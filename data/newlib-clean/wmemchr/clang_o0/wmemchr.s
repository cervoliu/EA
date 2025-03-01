wmemchr:
sub sp, sp, #0x30
str x0, [sp, #32]
str w1, [sp, #28]
str x2, [sp, #16]
str xzr, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #8]
ldr x9, [sp, #16]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp5
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #32]
ldr w8, [x8]
ldr w9, [sp, #28]
subs w8, w8, w9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #32]
str x8, [sp, #40]
b .Ltmp6
.Ltmp3:
ldr x8, [sp, #32]
add x8, x8, #0x4
str x8, [sp, #32]
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #8]
add x8, x8, #0x1
str x8, [sp, #8]
b .Ltmp0
.Ltmp5:
str xzr, [sp, #40]
b .Ltmp6
.Ltmp6:
ldr x0, [sp, #40]
add sp, sp, #0x30
ret