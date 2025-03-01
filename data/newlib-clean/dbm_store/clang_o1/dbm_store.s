dbm_store:
sub sp, sp, #0x30
stp x29, x30, [sp, #32]
add x29, sp, #0x20
sxtw x8, w2
cmp w5, #0x0
sxtw x10, w4
cset w9, eq // eq = none
ldr x11, [x0, #32]
mov x2, sp
stp x1, x8, [sp, #16]
lsl w8, w9, #3
stp x3, x10, [sp]
add x1, sp, #0x10
mov w3, w8
blr x11
ldp x29, x30, [sp, #32]
add sp, sp, #0x30
ret