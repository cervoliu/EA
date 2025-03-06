L0:
mov w8, 2146435072
cmp w8, w8
fmov x0, d0
smaxp v0.16b, v0.16b, v0.16b
orr w0, w8, w8
cset w0, lt