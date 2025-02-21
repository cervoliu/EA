L0:
cbz x1, L1
ldrsw x8, [x1, 8]
ldr x9, [x0, 104]
lsl x8, x8, 3
ldr x10, [x9, x8]
str x1, [x9, x8]
str x10, [x1]
L1:
ret