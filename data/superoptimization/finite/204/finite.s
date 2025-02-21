L0:
fmov x9, d0
sbfiz x9, x9, 32, 31
mov w8, -4
lsr w0, w8, 31
add w8, w9, w8
ret