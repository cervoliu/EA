_seed48_r:
.Ltmp0:
sub sp, sp, #0x10
mov x8, x0
adrp x9, .Ltmp0
adrp x0, .Ltmp0
add x0, x0, #0x0
str x8, [sp, #8]
str x1, [sp]
ldr x8, [sp, #8]
ldrh w8, [x8, #216]
strh w8, [x9]
ldr x8, [sp, #8]
ldrh w8, [x8, #218]
strh w8, [x0, #2]
ldr x8, [sp, #8]
ldrh w8, [x8, #220]
strh w8, [x0, #4]
ldr x8, [sp]
ldrh w8, [x8]
ldr x9, [sp, #8]
strh w8, [x9, #216]
ldr x8, [sp]
ldrh w8, [x8, #2]
ldr x9, [sp, #8]
strh w8, [x9, #218]
ldr x8, [sp]
ldrh w8, [x8, #4]
ldr x9, [sp, #8]
strh w8, [x9, #220]
ldr x9, [sp, #8]
mov w8, #0xe66d // #58989
strh w8, [x9, #222]
ldr x9, [sp, #8]
mov w8, #0xdeec // #57068
strh w8, [x9, #224]
ldr x9, [sp, #8]
mov w8, #0x5 // #5
strh w8, [x9, #226]
ldr x9, [sp, #8]
mov w8, #0xb // #11
strh w8, [x9, #228]
add sp, sp, #0x10
ret