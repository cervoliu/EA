finitef:
fmov w0, s0
mov w1, #0x7f7fffff // #2139095039
and w0, w0, #0x7fffffff
cmp w0, w1
cset w0, ls // ls = plast
ret