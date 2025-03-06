fmaxp v0.4h, v0.4h, v0.4h
sqsub v0.8b, v0.8b, v0.8b
fmov x9, d0
cmn w9, w9
cset w0, ne
L0: