wcpncpy:
sub sp, sp, #0x30
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str xzr, [sp, #40]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #8]
sub x0, x0, #0x1
str x0, [sp, #8]
ldr x1, [sp, #16]
add x0, x1, #0x4
str x0, [sp, #16]
ldr x0, [sp, #24]
add x2, x0, #0x4
str x2, [sp, #24]
ldr w1, [x1]
str w1, [x0]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
ldr x0, [sp, #24]
sub x0, x0, #0x4
str x0, [sp, #40]
b .Ltmp2
.Ltmp1:
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
.Ltmp2:
b .Ltmp4
.Ltmp3:
ldr x0, [sp, #24]
add x1, x0, #0x4
str x1, [sp, #24]
str wzr, [x0]
.Ltmp4:
ldr x0, [sp, #8]
sub x1, x0, #0x1
str x1, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp3  // b.any
ldr x0, [sp, #40]
cmp x0, #0x0
b.eq .Ltmp5  // b.none
ldr x0, [sp, #40]
b .Ltmp6
.Ltmp5:
ldr x0, [sp, #24]
.Ltmp6:
add sp, sp, #0x30
ret