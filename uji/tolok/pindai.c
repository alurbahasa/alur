#include <stdio.h>
#include <stdlib.h>
#include <string.h>
int main(void) {
    long long s = 0;
    for (int r = 0; r < 50; r++) {
        size_t n = 0, kap = 16;
        char *b = malloc(kap);
        for (int i = 0; i < 100000; i++) {
            if (n + 5 > kap) {
                kap *= 2;
                b = realloc(b, kap);
            }
            memcpy(b + n, "alur ", 5);
            n += 5;
        }
        for (size_t i = 0; i < n; i++)
            if (b[i] == 'a')
                s++;
        free(b);
    }
    printf("%lld\n", s);
    return 0;
}
