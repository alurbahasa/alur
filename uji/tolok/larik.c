#include <stdio.h>
#include <stdlib.h>
#define N 100000
int main(void) {
    long long *a = malloc(N * sizeof *a);
    for (long long i = 0; i < N; i++)
        a[i] = i;
    long long s = 0;
    for (long long r = 0; r < 1000; r++)
        for (long long i = 0; i < N; i++)
            s = (s + a[i] + r) % 1000003;
    free(a);
    printf("%lld\n", s);
    return 0;
}
