__malloc_unlock:
sub sp, sp, #0x10
str x0, [sp, #8]
nop
add sp, sp, #0x10
ret