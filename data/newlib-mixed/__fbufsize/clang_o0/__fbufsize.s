__fbufsize:
sub sp, sp, #0x10
str x0, [sp, #8]
ldr x8, [sp, #8]
ldrsw x0, [x8, #32]
add sp, sp, #0x10
ret