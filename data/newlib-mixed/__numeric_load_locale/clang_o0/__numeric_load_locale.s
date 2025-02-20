__numeric_load_locale:
sub sp, sp, #0x50
str x0, [sp, #72]
str x1, [sp, #64]
str x2, [sp, #56]
str x3, [sp, #48]
str xzr, [sp, #8]
ldr w0, [sp, #44]
add sp, sp, #0x50
ret