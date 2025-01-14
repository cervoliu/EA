dbm_close:
stp x29, x30, [sp, #-32]!
mov x29, sp
str x0, [sp, #24]
ldr x0, [sp, #24]
ldr x1, [x0, #8]
ldr x0, [sp, #24]
blr x1
nop
ldp x29, x30, [sp], #32
ret