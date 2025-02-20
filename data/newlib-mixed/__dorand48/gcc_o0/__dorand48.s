__dorand48:
sub sp, sp, #0x20
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
ldrh w0, [x0, #222]
and x1, x0, #0xffff
ldr x0, [sp]
ldrh w0, [x0]
and x0, x0, #0xffff
mul x1, x1, x0
ldr x0, [sp, #8]
ldrh w0, [x0, #228]
and x0, x0, #0xffff
add x0, x1, x0
str x0, [sp, #24]
ldr x0, [sp, #24]
and w0, w0, #0xffff
strh w0, [sp, #16]
ldr x0, [sp, #24]
lsr x0, x0, #16
str x0, [sp, #24]
ldr x0, [sp, #8]
ldrh w0, [x0, #222]
and x1, x0, #0xffff
ldr x0, [sp]
add x0, x0, #0x2
ldrh w0, [x0]
and x0, x0, #0xffff
mul x1, x1, x0
ldr x0, [sp, #8]
ldrh w0, [x0, #224]
and x2, x0, #0xffff
ldr x0, [sp]
ldrh w0, [x0]
and x0, x0, #0xffff
mul x0, x2, x0
add x0, x1, x0
ldr x1, [sp, #24]
add x0, x1, x0
str x0, [sp, #24]
ldr x0, [sp, #24]
and w0, w0, #0xffff
strh w0, [sp, #18]
ldr x0, [sp, #24]
lsr x0, x0, #16
str x0, [sp, #24]
ldr x0, [sp, #8]
ldrh w0, [x0, #222]
mov w1, w0
ldr x0, [sp]
add x0, x0, #0x4
ldrh w0, [x0]
mul w1, w1, w0
ldr x0, [sp, #8]
ldrh w0, [x0, #224]
mov w2, w0
ldr x0, [sp]
add x0, x0, #0x2
ldrh w0, [x0]
mul w0, w2, w0
add w1, w1, w0
ldr x0, [sp, #8]
ldrh w0, [x0, #226]
mov w2, w0
ldr x0, [sp]
ldrh w0, [x0]
mul w0, w2, w0
add w0, w1, w0
sxtw x0, w0
ldr x1, [sp, #24]
add x0, x1, x0
str x0, [sp, #24]
ldrh w1, [sp, #16]
ldr x0, [sp]
strh w1, [x0]
ldr x0, [sp]
add x0, x0, #0x2
ldrh w1, [sp, #18]
strh w1, [x0]
ldr x0, [sp]
add x0, x0, #0x4
ldr x1, [sp, #24]
and w1, w1, #0xffff
strh w1, [x0]
nop
add sp, sp, #0x20
ret