mov w8, 5
cmn w8, w8
csetm x0, vs
uaddlp v0.4s, v0.8h
L0: