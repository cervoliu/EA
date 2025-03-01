iswxdigit_l:
sub w8, w0, #0x30
and w9, w0, #0xffffffdf
sub w9, w9, #0x41
cmp w8, #0xa
ccmp w9, #0x6, #0x0, cs // cs = hs, nlast
cset w0, cc // cc = lo, ul, last
ret