unsigned int gcd_sub_u(unsigned int a, unsigned int b) {
    while (a != 0 && b != 0) {
        if (a > b) a = a - b;
        else b = b - a;
    }
    return a + b;
}

unsigned int gcd_recursive_u(unsigned int a, unsigned int b) {
    if (b == 0) {
        return a;
    } else {
        return gcd_recursive_u(b, a % b);
    }
}