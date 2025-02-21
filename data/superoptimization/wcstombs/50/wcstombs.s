cbz x2, L2
rbit x8, xzr
L0:
L1:
ldr w9, [x1, x8 lsl 2]
tst w9, 255
strb w9, [x0, x8]
b.eq L3
add x8, x8, 1
cmp x2, x8
b.ne L0
L2:
L3:
uxth w11, w1
ldr x10, [x1]