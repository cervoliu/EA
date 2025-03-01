_srand48_r:
.Ltmp0:
adrp x9, .Ltmp0
mov w8, #0x330e // #13070
lsr x10, x1, #16
strh w1, [x0, #218]
ldr d0, [x9]
strh w8, [x0, #216]
strh w10, [x0, #220]
stur d0, [x0, #222]
ret