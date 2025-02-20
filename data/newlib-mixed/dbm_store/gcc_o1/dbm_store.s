dbm_store:
stp x29, x30, [sp, #-48]!
mov x29, sp
sxtw x2, w2
stp x1, x2, [sp, #32]
sxtw x4, w4
stp x3, x4, [sp, #16]
cmp w5, #0x0
cset w3, eq // eq = none
ldr x4, [x0, #32]
lsl w3, w3, #3
add x2, sp, #0x10
add x1, sp, #0x20
blr x4
ldp x29, x30, [sp], #48
ret