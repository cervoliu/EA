wcscmp:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #8]
add x1, x0, #0x4
str x1, [sp, #8]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
mov w0, #0x0 // #0
b .Ltmp2
.Ltmp1:
ldr x0, [sp, #8]
ldr w1, [x0]
ldr x0, [sp]
add x2, x0, #0x4
str x2, [sp]
ldr w0, [x0]
cmp w1, w0
b.eq .Ltmp0  // b.none
ldr x0, [sp, #8]
ldr w1, [x0]
ldr x0, [sp]
sub x0, x0, #0x4
str x0, [sp]
ldr x0, [sp]
ldr w0, [x0]
sub w0, w1, w0
.Ltmp2:
add sp, sp, #0x10
ret