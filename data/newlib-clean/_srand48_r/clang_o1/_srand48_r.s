_srand48_r:
mov x10, #0xe66d // #58989
mov w8, #0x330e // #13070
movk x10, #0xdeec, lsl #16
lsr x9, x1, #16
movk x10, #0x5, lsl #32
strh w1, [x0, #218]
movk x10, #0xb, lsl #48
strh w8, [x0, #216]
strh w9, [x0, #220]
stur x10, [x0, #222]
ret