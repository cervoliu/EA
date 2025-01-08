dbm_delete:
stp x29, x30, [sp, #-32]!
sxtw x2, w2
mov x29, sp
ldr x3, [x0, #16]
stp x1, x2, [sp, #16]
add x1, sp, #0x10
mov w2, #0x0 // #0
blr x3
cmp w0, #0x0
csetm w0, ne // ne = any
ldp x29, x30, [sp], #32
ret