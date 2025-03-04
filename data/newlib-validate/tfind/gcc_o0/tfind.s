tfind:
stp x29, x30, [sp, #-64]!
mov x29, sp
str x0, [sp, #40]
str x1, [sp, #32]
str x2, [sp, #24]
ldr x0, [sp, #32]
str x0, [sp, #56]
ldr x0, [sp, #56]
cmp x0, #0x0
b.ne .Ltmp4  // b.any
mov x0, #0x0 // #0
b .Ltmp5
.Ltmp0:
ldr x0, [sp, #56]
ldr x0, [x0]
ldr x0, [x0]
ldr x2, [sp, #24]
mov x1, x0
ldr x0, [sp, #40]
blr x2
str w0, [sp, #52]
ldr w0, [sp, #52]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
ldr x0, [sp, #56]
ldr x0, [x0]
b .Ltmp5
.Ltmp1:
ldr w0, [sp, #52]
cmp w0, #0x0
b.ge .Ltmp2  // b.tcont
ldr x0, [sp, #56]
ldr x0, [x0]
add x0, x0, #0x8
b .Ltmp3
.Ltmp2:
ldr x0, [sp, #56]
ldr x0, [x0]
add x0, x0, #0x10
.Ltmp3:
str x0, [sp, #56]
.Ltmp4:
ldr x0, [sp, #56]
ldr x0, [x0]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov x0, #0x0 // #0
.Ltmp5:
ldp x29, x30, [sp], #64
ret