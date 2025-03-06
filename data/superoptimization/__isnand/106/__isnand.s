uaddlv h0, v0.16b
mov w8, 2146435072
L0:
fmov x9, d0
cmp w9, w8
csetm w0, ge
ret
usubl v0.8h, v0.8b, v0.8b