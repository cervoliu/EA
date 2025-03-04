argz_count:
sub sp, sp, #0x20
str x0, [sp, #8]
str x1, [sp]
str xzr, [sp, #16]
str wzr, [sp, #28]
b .Ltmp2
.Ltmp0:
ldrsw x0, [sp, #28]
ldr x1, [sp, #8]
add x0, x1, x0
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
ldr x0, [sp, #16]
add x0, x0, #0x1
str x0, [sp, #16]
.Ltmp1:
ldr w0, [sp, #28]
add w0, w0, #0x1
str w0, [sp, #28]
.Ltmp2:
ldrsw x0, [sp, #28]
ldr x1, [sp]
cmp x1, x0
b.hi .Ltmp0  // b.pmore
ldr x0, [sp, #16]
add sp, sp, #0x20
ret