L0:
fmov x9, d0
csetm w10, ne
mov w8, -2146435072
eor w9, w9, w10
ubfx x9, x9, 32, 4
asr w8, w8, 31
cmge v0.8b, v0.8b, v0.8b
add w0, w8, 1
ret