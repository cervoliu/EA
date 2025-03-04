dbm_fetch:
stp x29, x30, [sp, #-112]!
mov x29, sp
str x0, [sp, #40]
stp x1, x2, [sp, #24]
ldr x0, [sp, #24]
str x0, [sp, #72]
ldr w0, [sp, #32]
sxtw x0, w0
str x0, [sp, #80]
ldr x0, [sp, #40]
ldr x4, [x0, #24]
add x1, sp, #0x38
add x0, sp, #0x48
mov w3, #0x0 // #0
mov x2, x1
mov x1, x0
ldr x0, [sp, #40]
blr x4
str w0, [sp, #108]
ldr w0, [sp, #108]
cmp w0, #0x0
b.eq .Ltmp0  // b.none
str xzr, [sp, #56]
str xzr, [sp, #64]
.Ltmp0:
ldr x0, [sp, #56]
str x0, [sp, #88]
ldr x0, [sp, #64]
str w0, [sp, #96]
ldp x0, x1, [sp, #88]
ldp x29, x30, [sp], #112
ret