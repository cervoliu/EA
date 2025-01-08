iswxdigit_l:
sub w1, w0, #0x30
mov x0, #0x7e0000007e0000 // #35465847073800192
movk x0, #0x3ff
lsr x0, x0, x1
and x0, x0, #0x1
cmp w1, #0x37
csel w0, w0, wzr, cc // cc = lo, ul, last
ret