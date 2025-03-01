dbm_fetch:
stp x29, x30, [sp, #-48]!
mov x29, sp
sxtw x2, w2
stp x1, x2, [sp, #32]
ldr x4, [x0, #24]
mov w3, #0x0 // #0
add x2, sp, #0x10
add x1, sp, #0x20
blr x4
cbz w0, .Ltmp0
stp xzr, xzr, [sp, #16]
.Ltmp0:
ldr x0, [sp, #16]
ldr w1, [sp, #24]
ldp x29, x30, [sp], #48
ret