wcscpy:
sub sp, sp, #0x20
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
str wzr, [x0]
ldr x0, [sp, #8]
str x0, [sp, #24]
ldr x0, [sp]
str x0, [sp, #16]
b .Ltmp1
.Ltmp0:
ldr x1, [sp, #16]
add x0, x1, #0x4
str x0, [sp, #16]
ldr x0, [sp, #24]
add x2, x0, #0x4
str x2, [sp, #24]
ldr w1, [x1]
str w1, [x0]
.Ltmp1:
ldr x0, [sp, #16]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
ldr x0, [sp, #24]
str wzr, [x0]
ldr x0, [sp, #8]
add sp, sp, #0x20
ret