mempcpy:
sub sp, sp, #0x40
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x0, [sp, #24]
str x0, [sp, #56]
ldr x0, [sp, #16]
str x0, [sp, #48]
ldr x0, [sp, #8]
cmp x0, #0x1f
b.ls .Ltmp5  // b.plast
ldr x1, [sp, #48]
ldr x0, [sp, #56]
orr x0, x1, x0
and x0, x0, #0x7
cmp x0, #0x0
b.ne .Ltmp5  // b.any
ldr x0, [sp, #56]
str x0, [sp, #40]
ldr x0, [sp, #48]
str x0, [sp, #32]
b .Ltmp1
.Ltmp0:
ldr x1, [sp, #32]
add x0, x1, #0x8
str x0, [sp, #32]
ldr x0, [sp, #40]
add x2, x0, #0x8
str x2, [sp, #40]
ldr x1, [x1]
str x1, [x0]
ldr x1, [sp, #32]
add x0, x1, #0x8
str x0, [sp, #32]
ldr x0, [sp, #40]
add x2, x0, #0x8
str x2, [sp, #40]
ldr x1, [x1]
str x1, [x0]
ldr x1, [sp, #32]
add x0, x1, #0x8
str x0, [sp, #32]
ldr x0, [sp, #40]
add x2, x0, #0x8
str x2, [sp, #40]
ldr x1, [x1]
str x1, [x0]
ldr x1, [sp, #32]
add x0, x1, #0x8
str x0, [sp, #32]
ldr x0, [sp, #40]
add x2, x0, #0x8
str x2, [sp, #40]
ldr x1, [x1]
str x1, [x0]
ldr x0, [sp, #8]
sub x0, x0, #0x20
str x0, [sp, #8]
.Ltmp1:
ldr x0, [sp, #8]
cmp x0, #0x1f
b.hi .Ltmp0  // b.pmore
b .Ltmp3
.Ltmp2:
ldr x1, [sp, #32]
add x0, x1, #0x8
str x0, [sp, #32]
ldr x0, [sp, #40]
add x2, x0, #0x8
str x2, [sp, #40]
ldr x1, [x1]
str x1, [x0]
ldr x0, [sp, #8]
sub x0, x0, #0x8
str x0, [sp, #8]
.Ltmp3:
ldr x0, [sp, #8]
cmp x0, #0x7
b.hi .Ltmp2  // b.pmore
ldr x0, [sp, #40]
str x0, [sp, #56]
ldr x0, [sp, #32]
str x0, [sp, #48]
b .Ltmp5
.Ltmp4:
ldr x1, [sp, #48]
add x0, x1, #0x1
str x0, [sp, #48]
ldr x0, [sp, #56]
add x2, x0, #0x1
str x2, [sp, #56]
ldrb w1, [x1]
strb w1, [x0]
.Ltmp5:
ldr x0, [sp, #8]
sub x1, x0, #0x1
str x1, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp4  // b.any
ldr x0, [sp, #56]
add sp, sp, #0x40
ret