L0:
csetm w8, hi
raddhn v0.4h, v0.4s, v0.4s
fmov x9, d0
ubfiz x9, x9, 32, 31
cmn w9, w8
cset w0, hi