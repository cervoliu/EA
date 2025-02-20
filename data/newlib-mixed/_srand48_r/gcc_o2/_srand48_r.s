_srand48_r:
mov x2, #0xe66d // #58989
mov w3, #0x330e // #13070
movk x2, #0xdeec, lsl #16
strh w3, [x0, #216]
movk x2, #0x5, lsl #32
stur w1, [x0, #218]
movk x2, #0xb, lsl #48
stur x2, [x0, #222]
ret