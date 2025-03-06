L0:
fmov x9, d0
mov w8, -48
ubfiz x9, x9, 32, 31
lsr w0, w8, 31
ret
add w8, w9, w8
ubfx w10, w8, 0, 4