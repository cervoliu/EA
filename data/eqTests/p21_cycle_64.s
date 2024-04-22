    eor     x4, x3, x1
    cmp     x0, x3
    csel    x4, x4, xzr, eq
    eor     x2, x3, x2
    cmp     x0, x1
    csel    x2, x2, xzr, eq
    eor     x0, x4, x2
    eor     x0, x0, x3

; compiled by ARM64 gcc 13.2.0 with -O1 option
