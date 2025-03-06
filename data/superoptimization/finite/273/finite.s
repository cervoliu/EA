L0:
mov w8, -2146435072
lsr w0, w8, 31
add w8, w8, w8
ret
fmov x9, d0
sbfx x9, x9, 32, 31
negs w8, w0