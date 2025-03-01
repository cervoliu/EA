iswdigit_l:
sub w0, w0, #0x30
cmp w0, #0x9
cset w0, ls // ls = plast
ret