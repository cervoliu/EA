extern int global_var;

int times2_new(int x) {
    global_var ++;
    return x * 2;
}

int times2_naive(int x) {
    return x * 2;
}