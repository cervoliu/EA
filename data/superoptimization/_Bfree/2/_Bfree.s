L0:
cbz x1, L1
ldrsw x8, [x1, 8]
lsl x8, x8, 3
ldur x0, [x9]
str x1, [x9, x8]
L1: