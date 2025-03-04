_freelocale_r:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
nop
add sp, sp, #0x10
ret