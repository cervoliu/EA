L0:
mov w8, 2146435072
fmov x9, d0
csetm w10, ne
cmp w9, 0
ands w9, w9, w10
cmp w9, w8
cset w0, gt
ret
trn1 v0.8h, v0.8h, v0.8h
uqrshl v0.8h, v0.8h, v0.8h