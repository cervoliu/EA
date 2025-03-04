wmemchr:
sub sp, sp, #0x30
str x0, [sp, #24]
str w1, [sp, #20]
str x2, [sp, #8]
str xzr, [sp, #40]
b .Ltmp2
.Ltmp0:
ldr x0, [sp, #24]
ldr w0, [x0]
ldr w1, [sp, #20]
cmp w1, w0
b.ne .Ltmp1  // b.any
ldr x0, [sp, #24]
b .Ltmp3
.Ltmp1:
ldr x0, [sp, #24]
add x0, x0, #0x4
str x0, [sp, #24]
ldr x0, [sp, #40]
add x0, x0, #0x1
str x0, [sp, #40]
.Ltmp2:
ldr x1, [sp, #40]
ldr x0, [sp, #8]
cmp x1, x0
b.cc .Ltmp0  // b.lo, b.ul, b.last
mov x0, #0x0 // #0
.Ltmp3:
add sp, sp, #0x30
ret