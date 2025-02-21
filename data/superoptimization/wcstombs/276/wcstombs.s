L0:
ldtrsw x11, [x0]
cbz x2, L2
rbit x8, xzr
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
cneg x9, x9, ne
ldursw x10, [x1, 8]
uxth w10, w2