wcstombs:
sub sp, sp, #0x30
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str wzr, [sp, #44]
ldr x0, [sp, #8]
cmp x0, #0x0
b.eq .Ltmp2  // b.none
.Ltmp0:
ldr x0, [sp, #16]
add x1, x0, #0x4
str x1, [sp, #16]
ldr w2, [x0]
ldr x0, [sp, #24]
add x1, x0, #0x1
str x1, [sp, #24]
and w1, w2, #0xff
strb w1, [x0]
ldrb w0, [x0]
cmp w0, #0x0
b.eq .Ltmp1  // b.none
ldr w0, [sp, #44]
add w0, w0, #0x1
str w0, [sp, #44]
ldr x0, [sp, #8]
sub x0, x0, #0x1
str x0, [sp, #8]
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
b .Ltmp2
.Ltmp1:
nop
.Ltmp2:
ldrsw x0, [sp, #44]
add sp, sp, #0x30
ret