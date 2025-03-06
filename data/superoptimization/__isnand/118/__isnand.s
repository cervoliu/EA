L0:
fmov x9, d0
fcmeq v0.2s, v0.2s, 0
cmp w9, 0
csetm w8, pl
ngcs w9, w8
cset w0, hi