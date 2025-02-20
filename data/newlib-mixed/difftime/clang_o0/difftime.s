difftime:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
ldr x8, [sp, #8]
ldr x9, [sp]
subs x8, x8, x9
scvtf d0, x8
add sp, sp, #0x10
ret