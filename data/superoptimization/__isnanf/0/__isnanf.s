__isnanf:
fmov w9, s0
mov w8, #0x7f800000 // #2139095040
and w9, w9, #0x7fffffff
cmp w9, w8
cset w0, hi // hi = pmore
ret