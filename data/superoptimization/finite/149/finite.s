L0:
fmov x9, d0
mov w8, -2146435072
ubfx x0, x9, 32, 32
lsr w0, w8, 31
ret
add w8, w9, w8
fabd s9, s8, s0