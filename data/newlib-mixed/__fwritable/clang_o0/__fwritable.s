__fwritable:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x8, [sp, #8]
ldrsh w8, [x8, #16]
ands w8, w8, #0x18
cset w8, ne // ne = any
and w0, w8, #0x1
add sp, sp, #0x10
ret