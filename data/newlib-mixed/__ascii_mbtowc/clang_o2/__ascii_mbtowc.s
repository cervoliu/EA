__ascii_mbtowc:
sub sp, sp, #0x10
add x8, sp, #0xc
cmp x1, #0x0
csel x8, x8, x1, eq // eq = none
cbz x2, .Ltmp0
cbz x3, .Ltmp1
ldrb w9, [x2]
str w9, [x8]
ldrb w8, [x2]
cmp w8, #0x0
cset w0, ne // ne = any
add sp, sp, #0x10
ret
.Ltmp0:
mov w0, wzr
add sp, sp, #0x10
ret
.Ltmp1:
mov w0, #0xfffffffe // #-2
add sp, sp, #0x10
ret