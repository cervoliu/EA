fmov x9, d0
csetm w10, ne
bics w9, w9, w10
ssra v0.8b, v0.8b, lsr 8
csetm w0, hi
L0:
ubfiz x0, x0, 7, 2