__ascii_wctomb:
sub sp, sp, #0x30
str x0, [sp, #24]
str x1, [sp, #16]
str w2, [sp, #12]
str x3, [sp]
ldr w0, [sp, #12]
str w0, [sp, #44]
ldr x0, [sp, #16]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov w0, #0x0 // #0
b .Ltmp2
.Ltmp0:
ldr w0, [sp, #44]
cmp w0, #0xff
b.ls .Ltmp1  // b.plast
ldr x0, [sp, #24]
mov w1, #0x8a // #138
str w1, [x0]
mov w0, #0xffffffff // #-1
b .Ltmp2
.Ltmp1:
ldr w0, [sp, #44]
and w1, w0, #0xff
ldr x0, [sp, #16]
strb w1, [x0]
mov w0, #0x1 // #1
.Ltmp2:
add sp, sp, #0x30
ret