L0:
fmov x9, d0
sbfiz x9, x9, 32, 31
cset w10, lo
usubw v0.4s, v0.4s, v0.4h
mov w8, -2146435072
orr w9, w9, w10
asr w8, w8, 31
cmn w9, 16
add w0, w8, 1