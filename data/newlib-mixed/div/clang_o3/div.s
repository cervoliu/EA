div:
sdiv w9, w0, w1
msub w8, w9, w1, w0
tbnz w0, #31, .Ltmp1
tbz w8, #31, .Ltmp1
add w9, w9, #0x1
sub w8, w8, w1
.Ltmp0:
mov w0, w9
bfi x0, x8, #32, #32
ret
.Ltmp1:
tbz w0, #31, .Ltmp0
cmp w8, #0x1
b.lt .Ltmp0  // b.tstop
sub w9, w9, #0x1
add w8, w8, w1
mov w0, w9
bfi x0, x8, #32, #32
ret