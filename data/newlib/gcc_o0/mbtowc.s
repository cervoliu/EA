mbtowc:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
ldr x0, [sp, #16]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov w0, #0x0 // #0
b .Ltmp3
.Ltmp0:
ldr x0, [sp, #8]
cmp x0, #0x0
b.ne .Ltmp1  // b.any
mov w0, #0xffffffff // #-1
b .Ltmp3
.Ltmp1:
ldr x0, [sp, #24]
cmp x0, #0x0
b.eq .Ltmp2  // b.none
ldr x0, [sp, #16]
ldrb w0, [x0]
mov w1, w0
ldr x0, [sp, #24]
str w1, [x0]
.Ltmp2:
ldr x0, [sp, #16]
ldrb w0, [x0]
cmp w0, #0x0
cset w0, ne // ne = any
and w0, w0, #0xff
.Ltmp3:
add sp, sp, #0x20
ret