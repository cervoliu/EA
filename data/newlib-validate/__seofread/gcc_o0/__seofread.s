__seofread:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str w3, [sp, #4]
mov w0, #0x0 // #0
add sp, sp, #0x20
ret