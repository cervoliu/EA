dbm_firstkey:
stp x29, x30, [sp, #-96]!
mov x29, sp
str x0, [sp, #24]
ldr x0, [sp, #24]
ldr x4, [x0, #40]
add x1, sp, #0x28
add x0, sp, #0x38
mov w3, #0x3 // #3
mov x2, x1
mov x1, x0
ldr x0, [sp, #24]
blr x4
str w0, [sp, #92]
ldr w0, [sp, #92]
cmp w0, #0x0
b.eq .Ltmp0  // b.none
str xzr, [sp, #56]
.Ltmp0:
ldr x0, [sp, #56]
str x0, [sp, #72]
ldr x0, [sp, #64]
str w0, [sp, #80]
ldp x0, x1, [sp, #72]
ldp x29, x30, [sp], #96
ret