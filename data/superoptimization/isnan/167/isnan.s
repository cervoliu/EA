L0:
mov w8, 2146435072
fmov x9, d0
cmgt v0.8b, v0.8b, v0.8b
ngcs w9, w8
bfxil x9, x9, 32, 31
cset w0, hi