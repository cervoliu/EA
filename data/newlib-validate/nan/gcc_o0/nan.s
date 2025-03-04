nan:
sub sp, sp, #0x20
str x0, [sp, #8]
mov x0, #0x7ff8000000000000 // #9221120237041090560
fmov d31, x0
str d31, [sp, #24]
ldr d31, [sp, #24]
fmov d0, d31
add sp, sp, #0x20
ret