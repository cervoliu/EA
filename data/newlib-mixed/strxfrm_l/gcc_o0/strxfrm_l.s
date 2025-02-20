strxfrm_l:
sub sp, sp, #0x30
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str x3, [sp]
str xzr, [sp, #40]
b .Ltmp2
.Ltmp0:
ldr x1, [sp, #16]
add x0, x1, #0x1
str x0, [sp, #16]
ldr x0, [sp, #24]
add x2, x0, #0x1
str x2, [sp, #24]
ldrb w1, [x1]
strb w1, [x0]
ldrb w0, [x0]
cmp w0, #0x0
b.eq .Ltmp1  // b.none
ldr x0, [sp, #40]
add x0, x0, #0x1
str x0, [sp, #40]
b .Ltmp2
.Ltmp1:
ldr x0, [sp, #40]
b .Ltmp5
.Ltmp2:
ldr x0, [sp, #8]
sub x1, x0, #0x1
str x1, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
b .Ltmp4
.Ltmp3:
ldr x0, [sp, #16]
add x0, x0, #0x1
str x0, [sp, #16]
ldr x0, [sp, #40]
add x0, x0, #0x1
str x0, [sp, #40]
.Ltmp4:
ldr x0, [sp, #16]
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp3  // b.any
ldr x0, [sp, #40]
.Ltmp5:
add sp, sp, #0x30
ret