L0:
cbz x2, L2
rev64 x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
strb w9, [x0, x8]
tst w9, 255
b.eq L3
add x8, x8, 1
cmp x2, x8
b.ne L1
ret
L2:
L3:
cls wzr, w1
ldrsh w9, [x0]
ldaxrb w8, [x1]