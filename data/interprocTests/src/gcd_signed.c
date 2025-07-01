int gcd_mod(int x, int y) {
    while (y != 0) {
        int t = y;
        y = x % y;
        x = t;
    }
    return x;
}

int gcd_recursive(int x, int y) {
    if (y == 0) {
        return x;
    } else {
        return gcd_recursive(y, x % y);
    }
}

int abs(int x) {
    return (x < 0) ? -x : x;
}

int sgn(int x) {
    return (x > 0) - (x < 0);
}

int gcd_sub(int a, int b) {
    while (a != 0 && b != 0) {
        if (abs(a) > abs(b)) {
            if (sgn(a) == sgn(b)) a = a - b;
            else a = a + b;
        } else {
            if (sgn(a) == sgn(b)) b = b - a;
            else b = b + a;
        }
    }
    return a + b;
}