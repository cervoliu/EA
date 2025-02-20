div:
mov w3, w0
sdiv w2, w0, w1
mov x0, #0x0 // #0
bfxil x0, x2, #0, #32
msub w2, w2, w1, w3
bfi x0, x2, #32, #32
ret