L0:
cbz x2, L3
mov x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
strb w9, [x0, x8]
tst w9, 255
b.eq L2
add x8, x8, 1
cmp x2, x8
b.ne L1
ldtrsb w8, [x0]
rbit w2, w8
L2:
ret
L3: