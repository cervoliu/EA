L0:
mov w8, 2147483647
sbfx x9, x8, 2, 4
negs x9, x9, lsr 4
cset w0, ge
cmp w9, w8