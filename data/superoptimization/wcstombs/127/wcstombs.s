L0:
cbz x2, L3
rev x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
strb w9, [x0, x8]
tst w9, 255
b.eq L3
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
uxth w2, w1
L3:
uxth w9, w11
rev32 w9, w0