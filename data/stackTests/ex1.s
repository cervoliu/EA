_Z3p01i:
sub sp, sp, #16
str w0, [sp, #12]
ldr w8, [sp, #12]
asr w8, w8, #31
str w8, [sp, #8]
ldr w8, [sp, #12]
ldr w9, [sp, #8]
eor w8, w8, w9
str w8, [sp, #4]
ldr w8, [sp, #4]
ldr w9, [sp, #8]
subs w0, w8, w9
add sp, sp, #16
ret