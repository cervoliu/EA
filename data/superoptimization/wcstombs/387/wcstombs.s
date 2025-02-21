cbnz x2, L0
ldaxrb w2, [x1]
b L2
L0:
rev64 x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
tst w9, 255
strb w9, [x0, x8]
b.eq L3
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
ldaxrb w8, [x1]
L3: