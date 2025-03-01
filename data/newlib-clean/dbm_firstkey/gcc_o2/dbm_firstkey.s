dbm_firstkey:
stp x29, x30, [sp, #-48]!
mov w3, #0x3 // #3
mov x29, sp
add x2, sp, #0x20
ldr x4, [x0, #40]
add x1, sp, #0x10
blr x4
cmp w0, #0x0
ldr x2, [sp, #16]
ldr w1, [sp, #24]
csel x0, x2, xzr, eq // eq = none
ldp x29, x30, [sp], #48
ret
nop
nop
nop