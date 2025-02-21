L0:
ldursw x11, [x1]
cbz x2, L3
rev64 x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
strb w9, [x0, x8]
tst w9, 255
b.eq L3
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
L3:
tst w2, w8
ldurb w11, [x1]