timingsafe_bcmp:
sub sp, sp, #0x40
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x0, [sp, #24]
str x0, [sp, #56]
ldr x0, [sp, #16]
str x0, [sp, #48]
str wzr, [sp, #44]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #56]
add x1, x0, #0x1
str x1, [sp, #56]
ldrb w1, [x0]
ldr x0, [sp, #48]
add x2, x0, #0x1
str x2, [sp, #48]
ldrb w0, [x0]
eor w0, w1, w0
and w0, w0, #0xff
mov w1, w0
ldr w0, [sp, #44]
orr w0, w0, w1
str w0, [sp, #44]
ldr x0, [sp, #8]
sub x0, x0, #0x1
str x0, [sp, #8]
.Ltmp1:
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
ldr w0, [sp, #44]
cmp w0, #0x0
cset w0, ne // ne = any
and w0, w0, #0xff
add sp, sp, #0x40
ret