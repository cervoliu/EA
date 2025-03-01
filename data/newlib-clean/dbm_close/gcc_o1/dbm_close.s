dbm_close:
stp x29, x30, [sp, #-16]!
mov x29, sp
ldr x1, [x0, #8]
blr x1
ldp x29, x30, [sp], #16
ret