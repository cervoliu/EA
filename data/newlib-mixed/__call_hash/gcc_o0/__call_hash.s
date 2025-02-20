__call_hash:
stp x29, x30, [sp, #-64]!
mov x29, sp
str x0, [sp, #40]
str x1, [sp, #32]
str w2, [sp, #28]
ldr x0, [sp, #40]
ldr x2, [x0, #272]
ldrsw x0, [sp, #28]
mov x1, x0
ldr x0, [sp, #32]
blr x2
str w0, [sp, #56]
ldr x0, [sp, #40]
ldr w0, [x0, #44]
ldr w1, [sp, #56]
and w0, w1, w0
str w0, [sp, #60]
ldr x0, [sp, #40]
ldr w0, [x0, #40]
ldr w1, [sp, #60]
cmp w1, w0
b.le .Ltmp0
ldr x0, [sp, #40]
ldr w0, [x0, #48]
ldr w1, [sp, #60]
and w0, w1, w0
str w0, [sp, #60]
.Ltmp0:
ldr w0, [sp, #60]
ldp x29, x30, [sp], #64
ret