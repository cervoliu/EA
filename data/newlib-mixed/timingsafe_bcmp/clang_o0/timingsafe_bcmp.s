timingsafe_bcmp:
sub sp, sp, #0x30
str x0, [sp, #40]
str x1, [sp, #32]
str x2, [sp, #24]
ldr x8, [sp, #40]
str x8, [sp, #16]
ldr x8, [sp, #32]
str x8, [sp, #8]
str wzr, [sp, #4]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp3
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #16]
add x9, x8, #0x1
str x9, [sp, #16]
ldrb w8, [x8]
ldr x9, [sp, #8]
add x10, x9, #0x1
str x10, [sp, #8]
ldrb w9, [x9]
eor w9, w8, w9
ldr w8, [sp, #4]
orr w8, w8, w9
str w8, [sp, #4]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #24]
subs x8, x8, #0x1
str x8, [sp, #24]
b .Ltmp0
.Ltmp3:
ldr w8, [sp, #4]
subs w8, w8, #0x0
cset w8, ne // ne = any
and w0, w8, #0x1
add sp, sp, #0x30
ret