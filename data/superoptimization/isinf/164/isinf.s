mov w8, -2146435072
mvn v0.16b, v0.16b
fmov x9, d0
orr w10, w9, w8
asr w8, w8, 31
cset w10, ne
L0:
adds w0, w8, 1
fminnm h0, h0, h0
rorv w9, w10, w10
ret
fcmeq v1.2d, v0.2d, 0