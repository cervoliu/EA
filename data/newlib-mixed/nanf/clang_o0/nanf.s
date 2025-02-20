nanf:
sub sp, sp, #0x10
str x0, [sp, #8]
mov w8, #0x7fc00000 // #2143289344
fmov s0, w8
str s0, [sp, #4]
ldr s0, [sp, #4]
add sp, sp, #0x10
ret