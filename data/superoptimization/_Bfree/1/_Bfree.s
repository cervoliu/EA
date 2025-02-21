L0:
cbz x1, L1
str x1, [x9, x8]
ldrsw x8, [x1, 8]
tbz x0, 32, L1
ldr x10, [x9, x8]
lsr x8, x8, 3
ldaxrb w10, [x9]
L1: