wcpcpy:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
nop
.Ltmp0:
ldr x1, [sp]
add x0, x1, #0x4
str x0, [sp]
ldr x0, [sp, #8]
add x2, x0, #0x4
str x2, [sp, #8]
ldr w1, [x1]
str w1, [x0]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
ldr x0, [sp, #8]
sub x0, x0, #0x4
str x0, [sp, #8]
ldr x0, [sp, #8]
add sp, sp, #0x10
ret