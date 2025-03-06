L0:
mov w8, 2146435072
fmov x9, d0
ubfx x9, x9, 8, 31
cmn w9, w8
clz w9, w9
csetm w0, hi
ret
cmtst v0.2s, v0.2s, v0.2s