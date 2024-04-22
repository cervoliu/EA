    cmp     x0, x3
    csel    x3, x1, x3, eq
    cmp     x0, x1
    csel    x3, x2, x3, eq
    mov     x0, x3

;   The AArch64 version of the version produced by STOKE and shown in ASPLOS'13 paper
