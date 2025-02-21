func18:
ldrh    w8, [x1]
cmp     w8, w0, uxth
cset    w0, ne
beq	.end
.end:
ret
