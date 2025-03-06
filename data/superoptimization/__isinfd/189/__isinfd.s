L0:
facgt s0, s0, s0
mov w8, -2146435072
fmov x9, d0
eor w8, w9, w8
abs v0.4s, v0.4s
asr w8, w8, 31
add w0, w8, 1
orr w8, w9, w8
ret