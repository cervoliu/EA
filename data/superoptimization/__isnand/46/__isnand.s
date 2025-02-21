L0:
mov w8, 2146435072
fmov x9, d0
negs w9, w8
sub v0.8b, v0.8b, v0.8b
cset w0, ge
eor w8, w9, w8, 8