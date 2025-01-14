__flbf:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
ldrsh w0, [x0, #16]
and w0, w0, #0xffff
and w0, w0, #0x1
add sp, sp, #0x10
ret