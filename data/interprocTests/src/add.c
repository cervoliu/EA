#include "mymath.h"

extern int global_var;

void inc() {
    global_var ++;
}

int add(int a, int b) {
    inc();
    return a + b;
}
