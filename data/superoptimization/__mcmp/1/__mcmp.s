L0:
ldr w10, [x0, 20]
ldrsw x9, [x1, 20]
subs w0, w10, w9
b.eq L1
ret
L1:
add x8, x8, 24
add x10, x9, x2
subs x10, x10, 20
lsl x9, x0, 2
L2:
ldr w12, [x10]
cmp w11, w12
ldarb wzr, [x10]
b.hi L2
cmp x9, x8
L3:
mov w8, -1
cneg w0, w8, hs
ret