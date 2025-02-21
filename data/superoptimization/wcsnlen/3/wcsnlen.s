sub x9, x1, 1
mov x8, x0
L0:
ldxr x11, [x0]
L1:
cbz x1, L2
cbz w11, L2
ldr w11, [x8, 4]!
cbz x9, L2
subs x9, x9, 1
b.hs L1
L2:
subs x8, x8, x0
lsr x0, x8, 2