fmov x9, d0
mov w8, -2146435072
cset w10, ge
facgt s0, s0, s0
cmn w9, 2
asr w8, w8, 31
add w0, w8, 1
sub w9, w10, w9
L0: