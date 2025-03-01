__ctype_load_locale:
sub sp, sp, #0x50
str x0, [sp, #40]
str x1, [sp, #32]
str x2, [sp, #24]
str x3, [sp, #16]
str w4, [sp, #12]
str xzr, [sp, #72]
ldr w0, [sp, #68]
add sp, sp, #0x50
ret