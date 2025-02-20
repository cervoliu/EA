wmemset:
sub sp, sp, #0x30
str x0, [sp, #40]
str w1, [sp, #36]
str x2, [sp, #24]
ldr x8, [sp, #40]
str x8, [sp, #8]
str xzr, [sp, #16]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #16]
ldr x9, [sp, #24]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp3
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #36]
ldr x9, [sp, #8]
str w8, [x9]
ldr x8, [sp, #8]
add x8, x8, #0x4
str x8, [sp, #8]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #16]
add x8, x8, #0x1
str x8, [sp, #16]
b .Ltmp0
.Ltmp3:
ldr x0, [sp, #40]
add sp, sp, #0x30
ret