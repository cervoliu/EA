fxn1:
        movi    v1.2d, #0000000000000000
        add     x8, x0, #96
        str     xzr, [x0, #112]
        st1     { v1.16b }, [x8]
        add     x8, x0, #80
        st1     { v1.16b }, [x0]
        st1     { v1.16b }, [x8]
        add     x8, x0, #64
        st1     { v1.16b }, [x8]
        add     x8, x0, #48
        st1     { v1.16b }, [x8]
        add     x8, x0, #32
        st1     { v1.16b }, [x8]
        add     x8, x0, #16
        st1     { v1.16b }, [x8]
        ret
