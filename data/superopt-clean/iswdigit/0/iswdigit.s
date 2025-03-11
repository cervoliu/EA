iswdigit:
sub w8, w0, #0x30
cmp w8, #0xa
cset w0, cc // cc = lo, ul, last
ret