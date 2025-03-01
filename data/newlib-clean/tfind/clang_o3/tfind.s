tfind:
stp x29, x30, [sp, #-64]!
str x23, [sp, #16]
stp x22, x21, [sp, #32]
stp x20, x19, [sp, #48]
mov x29, sp
cbz x1, .Ltmp1
mov x21, x1
ldr x8, [x1]
cbz x8, .Ltmp1
mov x19, x2
mov x20, x0
mov w22, #0x10 // #16
mov w23, #0x8 // #8
.Ltmp0:
ldr x1, [x8]
mov x0, x20
blr x19
cbz w0, .Ltmp2
cmp w0, #0x0
ldr x9, [x21]
csel x8, x23, x22, lt // lt = tstop
add x10, x9, #0x8
ldr x8, [x9, x8]
add x9, x9, #0x10
csel x21, x10, x9, lt // lt = tstop
cbnz x8, .Ltmp0
.Ltmp1:
mov x0, xzr
ldp x20, x19, [sp, #48]
ldp x22, x21, [sp, #32]
ldr x23, [sp, #16]
ldp x29, x30, [sp], #64
ret
.Ltmp2:
ldr x0, [x21]
ldp x20, x19, [sp, #48]
ldp x22, x21, [sp, #32]
ldr x23, [sp, #16]
ldp x29, x30, [sp], #64
ret