div:
mov w2, w0
mov x0, #0x0 // #0
sdiv w3, w2, w1
msub w1, w3, w1, w2
bfxil x0, x3, #0, #32
bfi x0, x1, #32, #32
ret