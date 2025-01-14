wmemcmp:
sub sp, sp, #0x30
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str xzr, [sp, #40]
b .Ltmp3
.Ltmp0:
ldr x0, [sp, #24]
ldr w1, [x0]
ldr x0, [sp, #16]
ldr w0, [x0]
cmp w1, w0
b.eq .Ltmp2  // b.none
ldr x0, [sp, #24]
ldr w1, [x0]
ldr x0, [sp, #16]
ldr w0, [x0]
cmp w1, w0
b.ls .Ltmp1  // b.plast
mov w0, #0x1 // #1
b .Ltmp4
.Ltmp1:
mov w0, #0xffffffff // #-1
b .Ltmp4
.Ltmp2:
ldr x0, [sp, #24]
add x0, x0, #0x4
str x0, [sp, #24]
ldr x0, [sp, #16]
add x0, x0, #0x4
str x0, [sp, #16]
ldr x0, [sp, #40]
add x0, x0, #0x1
str x0, [sp, #40]
.Ltmp3:
ldr x1, [sp, #40]
ldr x0, [sp, #8]
cmp x1, x0
b.cc .Ltmp0  // b.lo, b.ul, b.last
mov w0, #0x0 // #0
.Ltmp4:
add sp, sp, #0x30
ret