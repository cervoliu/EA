rev x8, xzr
L0:
L1:
cbz x2, L2
ldr w9, [x1, x8 lsl 2]
strb w9, [x0, x8]
tst w9, 255
b.eq L3
add x8, x8, 1
cmp x2, x8
b.ne L0
L2:
ldtr w1, [x0, 5]
L3: