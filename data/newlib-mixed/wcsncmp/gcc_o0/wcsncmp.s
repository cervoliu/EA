wcsncmp:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov w0, #0x0 // #0
b .Ltmp4
.Ltmp0:
ldr x0, [sp, #24]
ldr w1, [x0]
ldr x0, [sp, #16]
add x2, x0, #0x4
str x2, [sp, #16]
ldr w0, [x0]
cmp w1, w0
b.eq .Ltmp1  // b.none
ldr x0, [sp, #24]
ldr w1, [x0]
ldr x0, [sp, #16]
sub x0, x0, #0x4
str x0, [sp, #16]
ldr x0, [sp, #16]
ldr w0, [x0]
sub w0, w1, w0
b .Ltmp4
.Ltmp1:
ldr x0, [sp, #24]
add x1, x0, #0x4
str x1, [sp, #24]
ldr w0, [x0]
cmp w0, #0x0
b.eq .Ltmp2  // b.none
ldr x0, [sp, #8]
sub x0, x0, #0x1
str x0, [sp, #8]
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
b .Ltmp3
.Ltmp2:
nop
.Ltmp3:
mov w0, #0x0 // #0
.Ltmp4:
add sp, sp, #0x20
ret