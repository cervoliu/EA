L0:
cbz x0, L1
ldaxrb w8, [x0]
cbz w8, L2
mov w8, -1
L1:
L2:
sbfm w0, w8, 0, 5