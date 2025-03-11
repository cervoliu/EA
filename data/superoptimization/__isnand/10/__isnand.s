L0:
movz w1, 7
fmov x9, d0
sqsub v0.8b, v0.8b, v0.8b
orr w8, w9, w1
cmp w9, w8
csetm w0, hi