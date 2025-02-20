isascii_l:
cmp w0, #0x7f
cset w0, ls // ls = plast
ret