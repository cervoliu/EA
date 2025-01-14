_seed48_r:
.Ltmp0:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
ldrh w1, [x0, #216]
adrp x0, .Ltmp0
add x0, x0, #0x0
strh w1, [x0]
ldr x0, [sp, #8]
ldrh w1, [x0, #218]
adrp x0, .Ltmp0
add x0, x0, #0x0
strh w1, [x0, #2]
ldr x0, [sp, #8]
ldrh w1, [x0, #220]
adrp x0, .Ltmp0
add x0, x0, #0x0
strh w1, [x0, #4]
ldr x0, [sp]
ldrh w1, [x0]
ldr x0, [sp, #8]
strh w1, [x0, #216]
ldr x0, [sp]
ldrh w1, [x0, #2]
ldr x0, [sp, #8]
strh w1, [x0, #218]
ldr x0, [sp]
ldrh w1, [x0, #4]
ldr x0, [sp, #8]
strh w1, [x0, #220]
ldr x0, [sp, #8]
mov w1, #0xffffe66d // #-6547
strh w1, [x0, #222]
ldr x0, [sp, #8]
mov w1, #0xffffdeec // #-8468
strh w1, [x0, #224]
ldr x0, [sp, #8]
mov w1, #0x5 // #5
strh w1, [x0, #226]
ldr x0, [sp, #8]
mov w1, #0xb // #11
strh w1, [x0, #228]
adrp x0, .Ltmp0
add x0, x0, #0x0
add sp, sp, #0x10
ret