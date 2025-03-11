iswxdigit:
sub w8, w0, #0x30
and w9, w0, #0xffffffdf
cmp w8, #0xa
sub w8, w9, #0x41
cset w9, cc // cc = lo, ul, last
cmp w8, #0x6
cset w8, cc // cc = lo, ul, last
orr w0, w9, w8
ret