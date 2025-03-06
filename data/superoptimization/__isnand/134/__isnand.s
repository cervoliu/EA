fmov x9, d0
mov w8, 2146435072
L0:
negs w9, w8
csetm w0, hi
umax v0.16b, v0.16b, v0.16b