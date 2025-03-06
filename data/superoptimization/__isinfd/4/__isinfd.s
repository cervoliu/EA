L0:
fmov x9, d0
fminp v0.2s, v0.2s, v0.2s
frintp v0.4h, v0.4h
mov w8, -2146435072
add w8, w9, w8
orr w8, w9, w8
asr w8, w8, 31
add w0, w8, 1