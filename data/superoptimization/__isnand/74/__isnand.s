L0:
fmov x9, d0
fcmlt v0.2s, v0.2s, 0
cmn w9, 0
cset w10, ne
orr w9, w9, w10
mov w8, 2146435072
cset w0, hi