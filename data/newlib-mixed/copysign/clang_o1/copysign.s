copysign:
fmov x8, d0
fmov x9, d1
bfxil x9, x8, #0, #63
fmov d0, x9
ret