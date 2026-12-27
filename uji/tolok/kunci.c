#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
/* Alamat terbuka, kapasitas pangkat dua. */
#define KAP (1u << 21)
static struct {
    long long k, v;
    int isi;
} e[KAP];
static size_t slot(long long k) {
    uint64_t x = (uint64_t)k * 0x9E3779B97F4A7C15u;
    size_t i = (size_t)(x >> 43);
    while (e[i].isi && e[i].k != k)
        i = (i + 1) & (KAP - 1);
    return i;
}
int main(void) {
    for (long long i = 0; i < 1000000; i++) {
        size_t j = slot(i);
        e[j].k = i;
        e[j].v = i % 1000;
        e[j].isi = 1;
    }
    long long s = 0;
    for (long long i = 0; i < 1000000; i++) {
        size_t j = slot(i);
        s += e[j].isi ? e[j].v : -1;
    }
    printf("%lld\n", s);
    return 0;
}
