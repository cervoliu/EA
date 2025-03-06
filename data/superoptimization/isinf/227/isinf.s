L0:
fmov x9, d0
mov w8, -2146435072
mul v0.2s, v0.2s, v0.2s
fmulx v0.2s, v0.2s, v0.2s
asr w8, w8, 31
add w0, w8, 1
ret
frecpe d0, d1