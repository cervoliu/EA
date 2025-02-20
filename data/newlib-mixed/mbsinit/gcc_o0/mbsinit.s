mbsinit:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
cmp x0, #0x0
b.eq .Ltmp0  // b.none
ldr x0, [sp, #8]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp1  // b.any
.Ltmp0:
mov w0, #0x1 // #1
b .Ltmp2
.Ltmp1:
mov w0, #0x0 // #0
.Ltmp2:
add sp, sp, #0x10
ret