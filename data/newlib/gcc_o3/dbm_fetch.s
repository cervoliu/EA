dbm_fetch:
stp x29, x30, [sp, #-48]!
sxtw x2, w2
mov w3, #0x0 // #0
mov x29, sp
ldr x4, [x0, #24]
stp x1, x2, [sp, #16]
add x2, sp, #0x20
add x1, sp, #0x10
blr x4
cbnz w0, .Ltmp0
ldr w1, [sp, #40]
ldr x0, [sp, #32]
mov w1, w1
ldp x29, x30, [sp], #48
ret
.Ltmp0:
mov x0, #0x0 // #0
mov w1, #0x0 // #0
ldp x29, x30, [sp], #48
mov w1, w1
ret
nop