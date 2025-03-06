L0:
cbz x1, L1
ldrsw x9, [x0, 104]
ldrsw x8, [x1, 8]
ldr x10, [x9, x8]
str x10, [x1]
str x1, [x9, x8]
L1: