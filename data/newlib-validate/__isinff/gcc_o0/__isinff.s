__isinff:
sub sp, sp, #0x20
str s0, [sp, #12]
ldr s31, [sp, #12]
str s31, [sp, #24]
ldr w0, [sp, #24]
str w0, [sp, #28]
ldr w0, [sp, #28]
and w0, w0, #0x7fffffff
str w0, [sp, #28]
ldr w1, [sp, #28]
mov w0, #0x7f800000 // #2139095040
cmp w1, w0
cset w0, eq // eq = none
and w0, w0, #0xff
add sp, sp, #0x20
ret