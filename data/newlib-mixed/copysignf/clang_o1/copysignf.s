copysignf:
fmov w8, s0
fmov w9, s1
bfxil w9, w8, #0, #31
fmov s0, w9
ret