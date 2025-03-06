L0:
fmov x9, d0
csetm w10, pl
negs w9, w10
uaddlp v0.4s, v0.8h
cset w0, mi