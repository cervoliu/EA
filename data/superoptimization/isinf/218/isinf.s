mov w8, -3
L0:
asr w8, w8, 4
addv s1, v0.4s
fmov x9, d0
cmn w9, 31
fcmeq h0, h0, h0
fmin h1, h0, h0
add w0, w8, 1