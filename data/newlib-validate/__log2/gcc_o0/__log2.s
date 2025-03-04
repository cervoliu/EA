__log2:
sub sp, sp, #0x20
str w0, [sp, #12]
mov w0, #0x1 // #1
str w0, [sp, #24]
str wzr, [sp, #28]
b .Ltmp1
.Ltmp0:
ldr w0, [sp, #24]
lsl w0, w0, #1
str w0, [sp, #24]
ldr w0, [sp, #28]
add w0, w0, #0x1
str w0, [sp, #28]
.Ltmp1:
ldr w1, [sp, #24]
ldr w0, [sp, #12]
cmp w1, w0
b.cc .Ltmp0  // b.lo, b.ul, b.last
ldr w0, [sp, #28]
add sp, sp, #0x20
ret