_srand48_r:
mov w2, #0x330e // #13070
strh w2, [x0, #216]
strh w1, [x0, #218]
lsr x1, x1, #16
strh w1, [x0, #220]
mov w1, #0xffffe66d // #-6547
strh w1, [x0, #222]
mov w1, #0xffffdeec // #-8468
strh w1, [x0, #224]
mov w1, #0x5 // #5
strh w1, [x0, #226]
mov w1, #0xb // #11
strh w1, [x0, #228]
ret