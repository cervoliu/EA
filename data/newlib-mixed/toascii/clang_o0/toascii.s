toascii:
sub sp, sp, #0x10
str w0, [sp, #12]
ldr w8, [sp, #12]
and w0, w8, #0x7f
add sp, sp, #0x10
ret