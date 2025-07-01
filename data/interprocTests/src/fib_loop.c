int fib_loop(int n) {
    if (n <= 0) return 0;
    int x = 1, y = 1;
    for (int i = 3; i <= n; ++i)
    {
        int z = x + y;
        x = y;
        y = z;
    }
    return y;
}