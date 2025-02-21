L0:
cbz x2, L2
rev64 x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
tst w9, 255
strb w9, [x0, x8]
b.eq L3
adds x8, x8, 1
cmp x2, x8
b.ne L1
L2:
sbfx w8, wzr, 1, 6
smsubl x11, w2, w8, x8
L3: