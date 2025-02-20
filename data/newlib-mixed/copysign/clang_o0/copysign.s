copysign:
sub sp, sp, #0x30
str d0, [sp, #40]
str d1, [sp, #32]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #40]
str x8, [sp, #16]
ldr w8, [sp, #20]
str w8, [sp, #28]
b .Ltmp1
.Ltmp1:
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #32]
str x8, [sp, #8]
ldr w8, [sp, #12]
str w8, [sp, #24]
b .Ltmp3
.Ltmp3:
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #40]
str x8, [sp]
ldr w8, [sp, #28]
and w8, w8, #0x7fffffff
ldr w9, [sp, #24]
and w9, w9, #0x80000000
orr w8, w8, w9
str w8, [sp, #4]
ldr x8, [sp]
str x8, [sp, #40]
b .Ltmp5
.Ltmp5:
ldr d0, [sp, #40]
add sp, sp, #0x30
ret