L0:
cbz x1, L1
ldr x10, [x9, x8]
ldursh x10, [x0]
lsl x8, x8, 3
ldr x9, [x0, 104]
str x1, [x9, x8]
L1: