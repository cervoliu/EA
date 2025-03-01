rand_r:
sub sp, sp, #0x20
str x0, [sp, #8]
ldr x0, [sp, #8]
ldr w0, [x0]
mov w0, w0
str x0, [sp, #24]
ldr x0, [sp, #24]
cmp x0, #0x0
b.ne .Ltmp0  // b.any
mov x0, #0x5987 // #22919
movk x0, #0x1234, lsl #16
str x0, [sp, #24]
.Ltmp0:
ldr x0, [sp, #24]
mov x1, #0xfb79 // #64377
movk x1, #0x1fe3, lsl #16
movk x1, #0x5af, lsl #32
movk x1, #0x41a7, lsl #48
smulh x1, x0, x1
asr x1, x1, #15
asr x0, x0, #63
sub x0, x1, x0
str x0, [sp, #16]
ldr x1, [sp, #16]
mov x0, #0xffffffffffff0ce3 // #-62237
movk x0, #0xfffe, lsl #16
mul x1, x1, x0
ldr x0, [sp, #24]
add x1, x1, x0
mov x0, #0x41a7 // #16807
mul x1, x1, x0
ldr x2, [sp, #16]
mov x0, #0xfffffffffffff4ec // #-2836
mul x0, x2, x0
add x0, x1, x0
str x0, [sp, #24]
ldr x0, [sp, #24]
cmp x0, #0x0
b.ge .Ltmp1  // b.tcont
ldr x1, [sp, #24]
mov x0, #0x7fffffff // #2147483647
add x0, x1, x0
str x0, [sp, #24]
.Ltmp1:
ldr x0, [sp, #24]
mov w1, w0
ldr x0, [sp, #8]
str w1, [x0]
ldr x0, [sp, #24]
and w0, w0, #0x7fffffff
add sp, sp, #0x20
ret