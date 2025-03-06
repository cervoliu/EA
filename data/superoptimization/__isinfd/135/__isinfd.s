faddp v0.2d, v0.2d, v0.2d
fmov x9, d0
mov w8, -2146435072
bfxil x9, x9, 32, 31
orn w1, w9, w9
adrp x0, L0
asr w8, w8, 31
and v0.8b, v0.8b, v0.8b
add w0, w8, 1
L0: