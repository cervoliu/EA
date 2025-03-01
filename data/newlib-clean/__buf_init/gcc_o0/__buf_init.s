__buf_init:
sub sp, sp, #0x20
str x0, [sp, #8]
str w1, [sp, #4]
ldr x0, [sp, #8]
add x0, x0, #0x258
str x0, [sp, #24]
ldr x0, [sp, #8]
ldr w1, [x0, #12]
ldr w0, [sp, #4]
add w0, w1, w0
sub w1, w0, #0x1
ldr x0, [sp, #8]
ldr w0, [x0, #16]
asr w0, w1, w0
str w0, [sp, #20]
ldr w2, [sp, #20]
ldr w1, [sp, #20]
mov w0, #0x6 // #6
cmp w2, #0x6
csel w0, w1, w0, ge // ge = tcont
str w0, [sp, #20]
ldr x0, [sp, #8]
ldr w1, [sp, #20]
str w1, [x0, #596]
ldr x0, [sp, #24]
ldr x1, [sp, #24]
str x1, [x0, #8]
ldr x0, [sp, #24]
ldr x1, [sp, #24]
str x1, [x0]
nop
add sp, sp, #0x20
ret