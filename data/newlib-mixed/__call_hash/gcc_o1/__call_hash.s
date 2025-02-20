__call_hash:
stp x29, x30, [sp, #-32]!
mov x29, sp
str x19, [sp, #16]
mov x19, x0
mov x0, x1
ldr x3, [x19, #272]
sxtw x1, w2
blr x3
ldp w1, w2, [x19, #40]
and w0, w0, w2
cmp w1, w0
b.ge .Ltmp0  // b.tcont
ldr w1, [x19, #48]
and w0, w0, w1
.Ltmp0:
ldr x19, [sp, #16]
ldp x29, x30, [sp], #32
ret