L0:
sdiv w9, w0, w1
msub w8, w9, w1, w0
tbnz w0, 31, L1
b L2
L1:
L2:
mov w0, w9
bfi x0, x8, 32, 32