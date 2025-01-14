wcsncat:
sub sp, sp, #0x40
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x0, [sp, #24]
str x0, [sp, #56]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #56]
add x0, x0, #0x4
str x0, [sp, #56]
.Ltmp1:
ldr x0, [sp, #56]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
ldr x0, [sp, #56]
str x0, [sp, #48]
ldr x0, [sp, #16]
str x0, [sp, #40]
b .Ltmp3
.Ltmp2:
ldr x1, [sp, #40]
add x0, x1, #0x4
str x0, [sp, #40]
ldr x0, [sp, #48]
add x2, x0, #0x4
str x2, [sp, #48]
ldr w1, [x1]
str w1, [x0]
ldr x0, [sp, #8]
sub x0, x0, #0x1
str x0, [sp, #8]
.Ltmp3:
ldr x0, [sp, #40]
ldr w0, [x0]
cmp w0, #0x0
b.eq .Ltmp4  // b.none
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp2  // b.any
.Ltmp4:
ldr x0, [sp, #48]
str wzr, [x0]
ldr x0, [sp, #24]
add sp, sp, #0x40
ret