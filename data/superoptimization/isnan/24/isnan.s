fmov x9, d0
L0:
csetm w10, ne
cmp w9, w10
cset w0, vs
subs w8, w9, w10