L0:
cbz x2, L2
rev64 x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
strb w9, [x0, x8]
tst w9, 255
b.eq L3
adds x8, x8, 1
cmp x2, x8
b.hi L1
L2:
sxtb w8, w2
ldurb w11, [x0]
L3:
tst w10, w1