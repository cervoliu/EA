L0:
cbz x2, L2
rev64 x8, xzr
L1:
ldr w9, [x1, x8 lsl 2]
tst w9, 255
strb w9, [x0, x8]
b.eq L2
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
ret
L3:
tbnz x11, 0, L2
ldnp w11, w0, [x1]