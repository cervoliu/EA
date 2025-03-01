__ascii_mbtowc:
sub sp, sp, #0x40
str x0, [sp, #40]
str x1, [sp, #32]
str x2, [sp, #24]
str x3, [sp, #16]
str x4, [sp, #8]
ldr x0, [sp, #24]
str x0, [sp, #56]
ldr x0, [sp, #32]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
add x0, sp, #0x34
str x0, [sp, #32]
.Ltmp0:
ldr x0, [sp, #24]
cmp x0, #0x0
b.ne .Ltmp1  // b.any
mov w0, #0x0 // #0
b .Ltmp4
.Ltmp1:
ldr x0, [sp, #16]
cmp x0, #0x0
b.ne .Ltmp2  // b.any
mov w0, #0xfffffffe // #-2
b .Ltmp4
.Ltmp2:
ldr x0, [sp, #56]
ldrb w0, [x0]
mov w1, w0
ldr x0, [sp, #32]
str w1, [x0]
ldr x0, [sp, #56]
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp3  // b.any
mov w0, #0x0 // #0
b .Ltmp4
.Ltmp3:
mov w0, #0x1 // #1
.Ltmp4:
add sp, sp, #0x40
ret