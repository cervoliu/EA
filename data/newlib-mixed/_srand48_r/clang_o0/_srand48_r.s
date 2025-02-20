_srand48_r:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
ldr x9, [sp, #8]
mov w8, #0x330e // #13070
strh w8, [x9, #216]
ldr x8, [sp]
ldr x9, [sp, #8]
strh w8, [x9, #218]
ldr x8, [sp]
lsr x8, x8, #16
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