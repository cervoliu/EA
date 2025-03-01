imaxdiv:
sub sp, sp, #0x20
str x0, [sp, #8]
str x1, [sp]
ldr x8, [sp, #8]
ldr x9, [sp]
sdiv x8, x8, x9
str x8, [sp, #16]
ldr x8, [sp, #8]
ldr x10, [sp]
sdiv x9, x8, x10
mul x9, x9, x10
subs x8, x8, x9
str x8, [sp, #24]
ldr x0, [sp, #16]
ldr x1, [sp, #24]
add sp, sp, #0x20
ret