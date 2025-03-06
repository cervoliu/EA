L0:
fmov x8, d0
umax v0.8b, v0.8b, v0.8b
frecpe h0, h0
mov w8, -2146435072
asr w8, w8, 31
fmaxp v0.4s, v0.4s, v0.4s
add w0, w8, 1