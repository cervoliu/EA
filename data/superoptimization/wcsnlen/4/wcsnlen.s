mov x8, x0
sub x9, x1, 1
L0:
cbnz x1, L1
b L2
rev64 x8, x10
L1:
ldrsw x11, [x8]
cbz w11, L2
ldr w12, [x8, 4]!
ldurb w11, [x8, 12]
subs x9, x9, 1
b.hs L1
L2:
sub x8, x8, x0
asr x0, x8, 2