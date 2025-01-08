finitef:
fmov w0, s0
and w0, w0, #0x7fffffff
mov w1, #0x7f7fffff // #2139095039
cmp w0, w1
cset w0, le
ret