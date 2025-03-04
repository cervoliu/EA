flsll:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov w0, #0x0 // #0
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #8]
clz x0, x0
mov w1, w0
mov w0, #0x40 // #64
sub w0, w0, w1
.Ltmp1:
add sp, sp, #0x10
ret