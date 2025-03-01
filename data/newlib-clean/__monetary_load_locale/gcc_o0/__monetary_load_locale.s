__monetary_load_locale:
sub sp, sp, #0xb0
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str x3, [sp]
str xzr, [sp, #168]
ldr w0, [sp, #164]
add sp, sp, #0xb0
ret