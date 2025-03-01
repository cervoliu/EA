dbm_firstkey:
sub sp, sp, #0x30
stp x29, x30, [sp, #32]
add x29, sp, #0x20
ldr x8, [x0, #40]
add x1, sp, #0x10
mov x2, sp
mov w3, #0x3 // #3
blr x8
ldp x29, x30, [sp, #32]
cmp w0, #0x0
ldr x8, [sp, #16]
ldr w1, [sp, #24]
csel x0, x8, xzr, eq // eq = none
add sp, sp, #0x30
ret