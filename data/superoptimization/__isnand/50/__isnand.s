fmov x9, d0
negs x9, x9
cmp w9, 0
L0:
cmp w9, w9
cset w0, lt
uhadd v0.2s, v0.2s, v0.2s