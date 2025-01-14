wcscat:
sub sp, sp, #0x30
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
str x0, [sp, #40]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #40]
add x0, x0, #0x4
str x0, [sp, #40]
.Ltmp1:
ldr x0, [sp, #40]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
ldr x0, [sp, #40]
str x0, [sp, #32]
ldr x0, [sp]
str x0, [sp, #24]
b .Ltmp3
.Ltmp2:
ldr x1, [sp, #24]
add x0, x1, #0x4
str x0, [sp, #24]
ldr x0, [sp, #32]
add x2, x0, #0x4
str x2, [sp, #32]
ldr w1, [x1]
str w1, [x0]
.Ltmp3:
ldr x0, [sp, #24]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp2  // b.any
ldr x0, [sp, #32]
str wzr, [x0]
ldr x0, [sp, #8]
add sp, sp, #0x30
ret