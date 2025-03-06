L0:
fmov x9, d0
mov w8, -2146435072
csetm w10, ne
mov w2, 2146435072
addv h0, v0.8h
add w0, w9, w8
asr w8, w8, 31
bics w0, w10, w9
cmn w9, 0
add w0, w8, 1