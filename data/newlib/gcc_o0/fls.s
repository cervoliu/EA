fls:
sub sp, sp, #0x10
str w0, [sp, #12]
ldr w0, [sp, #12]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
mov w0, #0x0 // #0
b .Ltmp1
.Ltmp0:
ldr w0, [sp, #12]
clz w0, w0
mov w1, w0
mov w0, #0x20 // #32
sub w0, w0, w1
.Ltmp1:
add sp, sp, #0x10
ret