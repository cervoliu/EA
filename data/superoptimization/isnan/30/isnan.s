L0:
mov w8, 2146435072
smull2 v0.2d, v0.4s, v0.4s[0]
cset w10, pl
umlsl v0.2d, v0.2s, v0.2s[0]
fmov x9, d0
cmp w10, w8
cset w0, eq