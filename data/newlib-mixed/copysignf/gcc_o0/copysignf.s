copysignf:
sub sp, sp, #0x30
str s0, [sp, #12]
str s1, [sp, #8]
ldr s31, [sp, #12]
str s31, [sp, #32]
ldr w0, [sp, #32]
str w0, [sp, #44]
ldr s31, [sp, #8]
str s31, [sp, #24]
ldr w0, [sp, #24]
str w0, [sp, #40]
ldr w0, [sp, #44]
and w1, w0, #0x7fffffff
ldr w0, [sp, #40]
and w0, w0, #0x80000000
orr w0, w1, w0
str w0, [sp, #16]
ldr s31, [sp, #16]
str s31, [sp, #12]
ldr s31, [sp, #12]
fmov s0, s31
add sp, sp, #0x30
ret