L0:
mov w8, 2146435072
fmov x10, d0
smlal v0.2d, v0.2s, v0.2s[1]
movi v0.2d, 0
ubfx x9, x8, 32, 31
cmp w9, w8
cset w10, ne
facgt h0, h0, h0
cset w0, hi
frsqrts d0, d0, d0
sri v0.4s, v0.4s, asr 31