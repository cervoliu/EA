__fpending:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x8, [sp, #8]
ldr x8, [x8]
ldr x9, [sp, #8]
ldr x9, [x9, #24]
subs x0, x8, x9
add sp, sp, #0x10
ret