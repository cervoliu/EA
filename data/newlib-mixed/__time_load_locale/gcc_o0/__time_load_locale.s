__time_load_locale:
sub sp, sp, #0x230
str x0, [sp, #24]
str x1, [sp, #16]
str x2, [sp, #8]
str x3, [sp]
str wzr, [sp, #556]
str xzr, [sp, #544]
ldr w0, [sp, #556]
add sp, sp, #0x230
ret