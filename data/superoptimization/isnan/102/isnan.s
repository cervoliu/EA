shrn v0.2s, v0.2d, asr 7
cmn w0, 0
fmaxnmv h0, v0.8h
L0:
cset w0, hi
ret
csetm w10, ne
orr w9, w10, w10
orr v0.2s, 64, lsl 8