L0:
mov w8, 2146435072
fmov x9, d0
tst w9, w8
cbz x8, L0
facgt h0, h0, h0
cset w0, hi