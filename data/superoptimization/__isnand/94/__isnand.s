mov w8, 2146435072
fminnm d0, d0, d0
L0:
csetm w9, hi
fmov x9, d0
rev x1, x9
sxth w0, w8