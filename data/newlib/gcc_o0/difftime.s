difftime:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
ldr x1, [sp, #8]
ldr x0, [sp]
sub x0, x1, x0
fmov d31, x0
scvtf d31, d31
fmov d0, d31
add sp, sp, #0x10
ret