fmov x9, d0
fmax d0, d0, d0
L0:
cset w10, gt
sbfiz x9, x9, 31, 31
mov w8, 2146435072
cmn w9, w8
eor w9, w9, w10
csetm w0, hi