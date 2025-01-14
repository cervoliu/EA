dbm_store:
stp x29, x30, [sp, #-96]!
mov x29, sp
str x0, [sp, #56]
stp x1, x2, [sp, #40]
stp x3, x4, [sp, #24]
str w5, [sp, #20]
ldr x0, [sp, #40]
str x0, [sp, #80]
ldr w0, [sp, #48]
sxtw x0, w0
str x0, [sp, #88]
ldr x0, [sp, #24]
str x0, [sp, #64]
ldr w0, [sp, #32]
sxtw x0, w0
str x0, [sp, #72]
ldr x0, [sp, #56]
ldr x4, [x0, #32]
ldr w0, [sp, #20]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
mov w0, #0x8 // #8
b .Ltmp1
.Ltmp0:
mov w0, #0x0 // #0
.Ltmp1:
add x2, sp, #0x40
add x1, sp, #0x50
mov w3, w0
ldr x0, [sp, #56]
blr x4
ldp x29, x30, [sp], #96
ret