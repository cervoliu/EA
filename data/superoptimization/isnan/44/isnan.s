fmov x9, d0
fmin h0, h0, h0
cmn w9, 5
rshrn2 v0.8h, v0.4s, asr 2
csetm w0, eq
L0: