wcsrchr:
sub sp, sp, #0x20
str x0, [sp, #8]
str w1, [sp, #4]
ldr x0, [sp, #8]
str x0, [sp, #24]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #24]
add x0, x0, #0x4
str x0, [sp, #24]
.Ltmp1:
ldr x0, [sp, #24]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
b .Ltmp4
.Ltmp2:
ldr x0, [sp, #24]
ldr w0, [x0]
ldr w1, [sp, #4]
cmp w1, w0
b.ne .Ltmp3  // b.any
ldr x0, [sp, #24]
b .Ltmp5
.Ltmp3:
ldr x0, [sp, #24]
sub x0, x0, #0x4
str x0, [sp, #24]
.Ltmp4:
ldr x1, [sp, #8]
ldr x0, [sp, #24]
cmp x1, x0
b.ls .Ltmp2  // b.plast
mov x0, #0x0 // #0
.Ltmp5:
add sp, sp, #0x20
ret