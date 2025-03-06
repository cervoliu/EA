cset w8, le
negs w8, w8
fmax h0, h0, h0
tst x8, x8, asr 24
L0:
mvn v0.8b, v0.8b
csetm w0, hi