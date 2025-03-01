dbm_firstkey:
sub sp, sp, #0x30
stp x29, x30, [sp, #32]
add x29, sp, #0x20
ldr x8, [x0, #40]
add x1, sp, #0x10
mov x2, sp
mov w3, #0x3 // #3
blr x8
cbz w0, .Ltmp0
str xzr, [sp, #16]
.Ltmp0:
ldp x29, x30, [sp, #32]
ldr x0, [sp, #16]
ldr w1, [sp, #24]
add sp, sp, #0x30
ret