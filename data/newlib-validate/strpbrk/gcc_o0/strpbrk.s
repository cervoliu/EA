strpbrk:
sub sp, sp, #0x20
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp]
str x0, [sp, #24]
b .Ltmp4
.Ltmp0:
ldr x0, [sp]
str x0, [sp, #24]
b .Ltmp3
.Ltmp1:
ldr x0, [sp, #8]
ldrb w1, [x0]
ldr x0, [sp, #24]
ldrb w0, [x0]
cmp w1, w0
b.ne .Ltmp2  // b.any
ldr x0, [sp, #8]
b .Ltmp5
.Ltmp2:
ldr x0, [sp, #24]
add x0, x0, #0x1
str x0, [sp, #24]
.Ltmp3:
ldr x0, [sp, #24]
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
ldr x0, [sp, #8]
add x0, x0, #0x1
str x0, [sp, #8]
.Ltmp4:
ldr x0, [sp, #8]
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
mov x0, #0x0 // #0
.Ltmp5:
add sp, sp, #0x20
ret