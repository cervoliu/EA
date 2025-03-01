__fwritable:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
ldrsh w0, [x0, #16]
and w0, w0, #0xffff
and w0, w0, #0x18
cmp w0, #0x0
cset w0, ne // ne = any
and w0, w0, #0xff
add sp, sp, #0x10
ret