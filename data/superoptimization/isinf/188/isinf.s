L0:
csetm w10, mi
fmov x9, d0
mov w8, -2146435072
fmax h1, h0, h0
adds w2, w10, w9
eor w9, w9, w10
asr w8, w8, 31
eor w8, w9, w8
add w8, w9, w8
add w0, w8, 1
ret
rev w1, w0