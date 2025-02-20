__ctype_load_locale:
sub sp, sp, #0x40
str x0, [sp, #56]
str x1, [sp, #48]
str x2, [sp, #40]
str x3, [sp, #32]
str w4, [sp, #28]
str xzr, [sp]
ldr w0, [sp, #24]
add sp, sp, #0x40
ret