mblen:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
cmp x0, #0x0
b.eq .Ltmp0  // b.none
ldr x0, [sp, #8]
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
.Ltmp0:
mov w0, #0x0 // #0
b .Ltmp3
.Ltmp1:
ldr x0, [sp]
cmp x0, #0x0
b.ne .Ltmp2  // b.any
mov w0, #0xffffffff // #-1
b .Ltmp3
.Ltmp2:
mov w0, #0x1 // #1
.Ltmp3:
add sp, sp, #0x10
ret