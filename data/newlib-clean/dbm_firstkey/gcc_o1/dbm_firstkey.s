dbm_firstkey:
stp x29, x30, [sp, #-48]!
mov x29, sp
ldr x4, [x0, #40]
mov w3, #0x3 // #3
add x2, sp, #0x10
add x1, sp, #0x20
blr x4
cbz w0, .Ltmp0
str xzr, [sp, #32]
.Ltmp0:
ldr x0, [sp, #32]
ldr w1, [sp, #40]
ldp x29, x30, [sp], #48
ret