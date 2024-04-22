p10:
    eor     x2, x0, x1
    and     x0, x0, x1
    cmp     x2, x0
    cset    x0, ls
    and     x0, x0, x1  ; add 1
    ret

; compiled by ARM64 gcc 13.2.0 with -O1 option