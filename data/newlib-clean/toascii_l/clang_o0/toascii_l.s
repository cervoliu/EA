toascii_l:
sub sp, sp, #0x10
str w0, [sp, #12]
str x1, [sp]
ldr w8, [sp, #12]
and w0, w8, #0x7f
add sp, sp, #0x10
ret