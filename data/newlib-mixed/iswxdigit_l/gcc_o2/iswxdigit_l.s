iswxdigit_l:
sub w0, w0, #0x30
mov x1, #0x7e0000007e0000 // #35465847073800192
movk x1, #0x3ff
cmp w0, #0x37
lsr x0, x1, x0
and w0, w0, #0x1
csel w0, w0, wzr, cc // cc = lo, ul, last
ret