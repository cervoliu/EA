__fpending:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x0, [sp, #8]
ldr x1, [x0]
ldr x0, [sp, #8]
ldr x0, [x0, #24]
sub x0, x1, x0
add sp, sp, #0x10
ret