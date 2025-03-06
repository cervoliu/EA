mov w8, -2146435072
fmov x9, d0
add w8, w9, w8
cmn w9, 6
cset w10, ls
orr w9, w9, w10
L0:
mov w10, 2146435072
sub w9, w10, w9
orr w8, w9, w8
add w0, w8, 1