L0:
rshrn2 v0.8h, v0.4s, asr 3
fmov x9, d0
fmaxnmp v0.2s, v0.2s, v0.2s
ubfiz x9, x9, 32, 31
cmn w9, 12
cset w10, vc
csetm w0, hi