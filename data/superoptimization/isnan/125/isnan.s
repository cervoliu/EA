b.hs L0
eon x10, x1, x9
fminp v0.4s, v0.4s, v0.4s
sbfiz x9, x9, 32, 31
sshll2 v0.4s, v0.8h, lsl 0
cmp w2, 0
L0:
csetm w0, lo