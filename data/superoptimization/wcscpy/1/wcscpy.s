L0:
mov x8, x0
ldr w9, [x1]
cbz w9, L2
add x10, x1, 4
L1:
str w9, [x8], 4
ldr w9, [x10], 4
cbnz w9, L1
L2:
str wzr, [x8]
ldursw x8, [x1]