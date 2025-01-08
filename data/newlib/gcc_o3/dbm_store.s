dbm_store:
stp x29, x30, [sp, #-48]!
cmp w5, #0x0
sxtw x4, w4
mov x29, sp
cset w6, eq // eq = none
ldr x5, [x0, #32]
sxtw x2, w2
stp x1, x2, [sp, #16]
add x2, sp, #0x20
add x1, sp, #0x10
stp x3, x4, [sp, #32]
lsl w3, w6, #3
blr x5
ldp x29, x30, [sp], #48
ret