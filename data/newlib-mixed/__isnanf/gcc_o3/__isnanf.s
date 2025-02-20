__isnanf:
fmov w0, s0
mov w1, #0x7f800000 // #2139095040
and w0, w0, #0x7fffffff
cmp w0, w1
cset w0, hi // hi = pmore
ret