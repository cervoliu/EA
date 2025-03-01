__ascii_mbtowc:
sub sp, sp, #0x10
cmp x1, #0x0
add x0, sp, #0xc
csel x1, x0, x1, eq // eq = none
cbz x2, .Ltmp1
cbz x3, .Ltmp2
ldrb w0, [x2]
str w0, [x1]
ldrb w0, [x2]
cmp w0, #0x0
cset w0, ne // ne = any
.Ltmp0:
add sp, sp, #0x10
ret
.Ltmp1:
mov w0, #0x0 // #0
add sp, sp, #0x10
ret
.Ltmp2:
mov w0, #0xfffffffe // #-2
b .Ltmp0