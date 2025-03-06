cmn w9, 0
fmov x0, d0
rsubhn v0.8b, v0.8h, v0.8h
cset w10, lo
mov w8, 2146435072
L0:
csetm w0, hi