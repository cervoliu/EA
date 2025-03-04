toascii:
sub sp, sp, #0x10
str w0, [sp, #12]
ldr w0, [sp, #12]
and w0, w0, #0x7f
add sp, sp, #0x10
ret