dbm_fetch:
sub sp, sp, #0x30
stp x29, x30, [sp, #32]
add x29, sp, #0x20
sxtw x8, w2
ldr x9, [x0, #24]
mov x2, sp
mov w3, wzr
stp x1, x8, [sp, #16]
add x1, sp, #0x10
blr x9
cbz w0, .Ltmp0
stp xzr, xzr, [sp]
.Ltmp0:
ldp x29, x30, [sp, #32]
ldr x0, [sp]
ldr w1, [sp, #8]
add sp, sp, #0x30
ret