L0:
fmov x9, d0
mov w8, -2146435072
add w8, w9, w8
orr w8, w9, w8
bfi x9, x9, 32, 31
cset w10, ne
orr w9, w9, w10
asr w8, w8, 31
usubw v0.8h, v0.8h, v0.8b
add w0, w8, 1