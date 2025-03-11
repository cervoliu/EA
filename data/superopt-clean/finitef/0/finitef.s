finitef:
fmov w9, s0
mov w8, #0x7f800000 // #2139095040
bics wzr, w8, w9
cset w0, ne // ne = any
ret