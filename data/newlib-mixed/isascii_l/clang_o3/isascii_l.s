isascii_l:
cmp w0, #0x80
cset w0, cc // cc = lo, ul, last
ret