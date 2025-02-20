dbm_store:
sub sp, sp, #0x60
stp x29, x30, [sp, #80]
add x29, sp, #0x50
stur x1, [x29, #-16]
stur x2, [x29, #-8]
stur x3, [x29, #-32]
stur x4, [x29, #-24]
str x0, [sp, #40]
str w5, [sp, #36]
ldur x8, [x29, #-16]
add x1, sp, #0x10
str x8, [sp, #16]
ldursw x8, [x29, #-8]
str x8, [sp, #24]
ldur x8, [x29, #-32]
mov x2, sp
str x8, [sp]
ldursw x8, [x29, #-24]
str x8, [sp, #8]
ldr x8, [sp, #40]
ldr x8, [x8, #32]
ldr x0, [sp, #40]
ldr w9, [sp, #36]
mov w10, wzr
subs w9, w9, #0x0
cset w9, eq // eq = none
and w11, w9, #0x1
mov w9, #0x8 // #8
ands w11, w11, #0x1
csel w3, w9, w10, ne // ne = any
blr x8
ldp x29, x30, [sp, #80]
add sp, sp, #0x60
ret