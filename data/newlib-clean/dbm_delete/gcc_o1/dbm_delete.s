dbm_delete:
stp x29, x30, [sp, #-32]!
mov x29, sp
sxtw x2, w2
stp x1, x2, [sp, #16]
ldr x3, [x0, #16]
mov w2, #0x0 // #0
add x1, sp, #0x10
blr x3
cmp w0, #0x0
csetm w0, ne // ne = any
ldp x29, x30, [sp], #32
ret