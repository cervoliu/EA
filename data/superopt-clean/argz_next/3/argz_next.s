cbz x2, L2
cbz x1, L1
b L0
b L0
ldtrsw x9, [x2]
bfm w8, w0, 2, 7
bfc x9, 8, 8
L0:
ldrb w8, [x2], 1
cbnz w8, L0
ldurh w8, [x2, -1]
adds w0, w2, wzr
L1:
L2:
cmp x1, 16
csel x0, xzr, x0, lo