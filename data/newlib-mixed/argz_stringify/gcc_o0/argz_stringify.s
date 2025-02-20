argz_stringify:
sub sp, sp, #0x30
str x0, [sp, #24]
str x1, [sp, #16]
str w2, [sp, #12]
ldr x0, [sp, #16]
cmp x0, #0x1
b.ls .Ltmp3  // b.plast
str xzr, [sp, #40]
b .Ltmp2
.Ltmp0:
ldr x1, [sp, #24]
ldr x0, [sp, #40]
add x0, x1, x0
ldrb w0, [x0]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
ldr x1, [sp, #24]
ldr x0, [sp, #40]
add x0, x1, x0
ldr w1, [sp, #12]
and w1, w1, #0xff
strb w1, [x0]
.Ltmp1:
ldr x0, [sp, #40]
add x0, x0, #0x1
str x0, [sp, #40]
.Ltmp2:
ldr x0, [sp, #16]
sub x0, x0, #0x1
ldr x1, [sp, #40]
cmp x1, x0
b.cc .Ltmp0  // b.lo, b.ul, b.last
.Ltmp3:
nop
add sp, sp, #0x30
ret