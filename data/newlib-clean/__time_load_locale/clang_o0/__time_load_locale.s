__time_load_locale:
str x29, [sp, #-16]!
sub sp, sp, #0x230
str x0, [sp, #552]
str x1, [sp, #544]
str x2, [sp, #536]
str x3, [sp, #528]
str wzr, [sp, #524]
str xzr, [sp, #8]
ldr w0, [sp, #524]
add sp, sp, #0x230
ldr x29, [sp], #16
ret