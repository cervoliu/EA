wmemset:
sub sp, sp, #0x30
str x0, [sp, #24]
str w1, [sp, #20]
str x2, [sp, #8]
ldr x0, [sp, #24]
str x0, [sp, #32]
str xzr, [sp, #40]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #32]
ldr w1, [sp, #20]
str w1, [x0]
ldr x0, [sp, #32]
add x0, x0, #0x4
str x0, [sp, #32]
ldr x0, [sp, #40]
add x0, x0, #0x1
str x0, [sp, #40]
.Ltmp1:
ldr x1, [sp, #40]
ldr x0, [sp, #8]
cmp x1, x0
b.cc .Ltmp0  // b.lo, b.ul, b.last
ldr x0, [sp, #24]
add sp, sp, #0x30
ret