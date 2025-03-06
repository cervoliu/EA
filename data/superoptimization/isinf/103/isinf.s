L0:
fmov x9, d0
mov w8, -2146435072
add w8, w9, w8
orr w8, w9, w8
asr w8, w8, 31
mov w10, 1
uaddlp v0.4s, v0.8h
uhadd v0.4s, v0.4s, v0.4s
add w0, w8, 1