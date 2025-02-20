dbm_fetch:
sub sp, sp, #0x30
stp x29, x30, [sp, #32]
add x29, sp, #0x20
sxtw x8, w2
ldr x9, [x0, #24]
mov x2, sp
mov w3, wzr
stp x1, x8, [sp, #16]
add x1, sp, #0x10
blr x9
ldp x29, x30, [sp, #32]
cmp w0, #0x0
ldr x8, [sp]
ldr w9, [sp, #8]
csel x0, x8, xzr, eq // eq = none
csel x1, x9, xzr, eq // eq = none
add sp, sp, #0x30
ret