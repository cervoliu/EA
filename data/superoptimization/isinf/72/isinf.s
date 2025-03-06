L0:
fmov x9, d0
fcmeq h1, h0, h0
cmn w9, 0
mov w8, -2146435072
csetm x1, lo
asr w8, w1, 31
add w0, w8, 1
add w8, w9, w8
fabd s0, s1, s0