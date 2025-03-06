fmov x9, d0
mov w8, 31
negs w9, w8
csetm w0, pl
L0:
ssubl v0.8h, v0.8b, v0.8b