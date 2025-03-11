L0:
fmov x9, d0
mov w8, 2146435072
cset w10, vc
ubfx x9, x9, 6, 31
cmn w9, 0
orr w9, w9, w10
cset w0, hi
ret
saba v0.8h, v0.8h, v0.8h