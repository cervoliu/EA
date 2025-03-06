fmov x9, d0
rbit v0.16b, v0.16b
uabd v0.4h, v0.4h, v0.4h
cmn w9, 7
cset w0, hi
L0: