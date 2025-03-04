decrement:
sub sp, sp, #0x20
str x0, [sp, #8]
ldr x0, [sp, #8]
add x0, x0, #0x18
str x0, [sp, #24]
ldr x0, [sp, #8]
ldr w0, [x0, #20]
sxtw x0, w0
lsl x0, x0, #2
ldr x1, [sp, #24]
add x0, x1, x0
str x0, [sp, #16]
.Ltmp0:
ldr x0, [sp, #24]
ldr w0, [x0]
cmp w0, #0x0
b.eq .Ltmp1  // b.none
ldr x0, [sp, #24]
ldr w0, [x0]
sub w1, w0, #0x1
ldr x0, [sp, #24]
str w1, [x0]
b .Ltmp2
.Ltmp1:
ldr x0, [sp, #24]
add x1, x0, #0x4
str x1, [sp, #24]
mov w1, #0xffffffff // #-1
str w1, [x0]
ldr x1, [sp, #24]
ldr x0, [sp, #16]
cmp x1, x0
b.cc .Ltmp0  // b.lo, b.ul, b.last
.Ltmp2:
mov w0, #0x10 // #16
add sp, sp, #0x20
ret