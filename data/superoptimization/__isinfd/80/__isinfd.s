L0:
mov w8, -2146435072
fmov x9, d0
cset w10, ne
subs w9, w9, w10
asr w8, w8, 31
add w0, w8, 1
fneg h0, h0
facgt h0, h0, h0