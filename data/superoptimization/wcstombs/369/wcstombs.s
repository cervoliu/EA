L0:
cbz x2, L2
rbit x8, xzr
ldr w10, [x0]
L1:
ldr w9, [x1, x8 lsl 2]
tst w9, 255
strb w9, [x0, x8]
b.eq L3
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
asrv w10, w1, w2
L3:
cmp w2, w8