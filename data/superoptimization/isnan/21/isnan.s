L0:
fmov x9, d0
mov w8, 2146435072
cset w10, ne
orr w8, w9, w10
cmp w9, w8
csetm w0, hi
ret
subhn v0.4h, v0.4s, v0.4s
smnegl x2, w0, w1