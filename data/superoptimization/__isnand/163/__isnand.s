fmov x9, d0
cset w10, ne
cmn w9, 0
L0:
mov w8, 2146435072
shsub v0.4s, v0.4s, v0.4s
cset w0, hs