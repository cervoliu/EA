_srand48_r:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
mov w1, #0x330e // #13070
strh w1, [x0, #216]
ldr x0, [sp]
and w1, w0, #0xffff
ldr x0, [sp, #8]
strh w1, [x0, #218]
ldr x0, [sp]
lsr x0, x0, #16
and w1, w0, #0xffff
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
nop
add sp, sp, #0x10
ret