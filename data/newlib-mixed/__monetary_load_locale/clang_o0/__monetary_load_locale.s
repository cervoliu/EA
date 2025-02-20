__monetary_load_locale:
sub sp, sp, #0xb0
str x0, [sp, #168]
str x1, [sp, #160]
str x2, [sp, #152]
str x3, [sp, #144]
str xzr, [sp, #8]
ldr w0, [sp, #140]
add sp, sp, #0xb0
ret