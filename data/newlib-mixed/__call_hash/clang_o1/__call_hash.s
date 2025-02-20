__call_hash:
stp x29, x30, [sp, #-32]!
str x19, [sp, #16]
mov x29, sp
mov x8, x1
mov x19, x0
sxtw x1, w2
ldr x9, [x0, #272]
mov x0, x8
blr x9
ldp w9, w8, [x19, #40]
and w0, w8, w0
cmp w0, w9
b.le .Ltmp0
ldr w8, [x19, #48]
and w0, w8, w0
.Ltmp0:
ldr x19, [sp, #16]
ldp x29, x30, [sp], #32
ret