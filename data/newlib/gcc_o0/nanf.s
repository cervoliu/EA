nanf:
sub sp, sp, #0x20
str x0, [sp, #8]
mov w0, #0x7fc00000 // #2143289344
fmov s31, w0
str s31, [sp, #28]
ldr s31, [sp, #28]
fmov s0, s31
add sp, sp, #0x20
ret