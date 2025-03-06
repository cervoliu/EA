L0:
fmov x9, d0
cmn w9, 7
csetm w0, hi
sabdl2 v0.4s, v0.8h, v0.8h
sxtl v0.4s, v0.4h