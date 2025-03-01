__dorand48:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
ldr x8, [sp, #24]
ldrh w8, [x8, #222]
ldr x9, [sp, #16]
ldrh w9, [x9]
mul x8, x8, x9
ldr x9, [sp, #24]
ldrh w9, [x9, #228]
add x8, x8, x9
str x8, [sp, #8]
ldr x8, [sp, #8]
strh w8, [sp, #4]
ldr x8, [sp, #8]
lsr x8, x8, #16
str x8, [sp, #8]
ldr x8, [sp, #24]
ldrh w8, [x8, #222]
ldr x9, [sp, #16]
ldrh w9, [x9, #2]
mul x8, x8, x9
ldr x9, [sp, #24]
ldrh w9, [x9, #224]
ldr x10, [sp, #16]
ldrh w10, [x10]
mul x9, x9, x10
add x9, x8, x9
ldr x8, [sp, #8]
add x8, x8, x9
str x8, [sp, #8]
ldr x8, [sp, #8]
strh w8, [sp, #6]
ldr x8, [sp, #8]
lsr x8, x8, #16
str x8, [sp, #8]
ldr x8, [sp, #24]
ldrh w8, [x8, #222]
ldr x9, [sp, #16]
ldrh w9, [x9, #4]
mul w8, w8, w9
ldr x9, [sp, #24]
ldrh w9, [x9, #224]
ldr x10, [sp, #16]
ldrh w10, [x10, #2]
mul w9, w9, w10
add w8, w8, w9
ldr x9, [sp, #24]
ldrh w9, [x9, #226]
ldr x10, [sp, #16]
ldrh w10, [x10]
mul w9, w9, w10
add w9, w8, w9
ldr x8, [sp, #8]
add x8, x8, w9, sxtw
str x8, [sp, #8]
ldrh w8, [sp, #4]
ldr x9, [sp, #16]
strh w8, [x9]
ldrh w8, [sp, #6]
ldr x9, [sp, #16]
strh w8, [x9, #2]
ldr x8, [sp, #8]
ldr x9, [sp, #16]
strh w8, [x9, #4]
add sp, sp, #0x20
ret