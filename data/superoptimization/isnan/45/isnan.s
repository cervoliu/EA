L0:
fmov x9, d0
mov w8, 2146435072
addv s0, v0.4s
cset w10, ne
cmn w9, 24
cset w0, hi
ret