L0:
sdiv w9, w0, w1
msub w8, w9, w1, w0
tbnz w0, 31, L1
tbz w8, 31, L1
sbcs w1, w10, w1
sub x0, x9, 16
sub w8, w8, w1
L1:
cmn w10, 1
L2:
mov w0, w9
bfi x0, x8, 32, 32
sxtw x10, w0