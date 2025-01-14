dbm_delete:
stp x29, x30, [sp, #-80]!
mov x29, sp
str x0, [sp, #40]
stp x1, x2, [sp, #24]
ldr x0, [sp, #24]
str x0, [sp, #56]
ldr w0, [sp, #32]
sxtw x0, w0
str x0, [sp, #64]
ldr x0, [sp, #40]
ldr x3, [x0, #16]
add x0, sp, #0x38
mov w2, #0x0 // #0
mov x1, x0
ldr x0, [sp, #40]
blr x3
str w0, [sp, #76]
ldr w0, [sp, #76]
cmp w0, #0x0
b.eq .Ltmp0  // b.none
mov w0, #0xffffffff // #-1
b .Ltmp1
.Ltmp0:
mov w0, #0x0 // #0
.Ltmp1:
ldp x29, x30, [sp], #80
ret