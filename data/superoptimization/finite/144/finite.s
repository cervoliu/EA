L0:
mov w8, -2146435072
lsr w0, w8, 31
fmov x9, d0
ubfx x9, x9, 32, 31
fcmeq v8.2s, v0.2s, 0