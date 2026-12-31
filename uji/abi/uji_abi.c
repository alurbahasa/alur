/* Sisi C uji ABI agregat `luar` Win64 (Desain Kodegen 2m). */
#include <stdint.h>

#define EKSPOR __declspec(dllexport)

typedef struct { int8_t a; } U1;
typedef struct { int16_t a; } U2;
typedef struct { uint8_t a, b, c; } U3;
typedef struct { int32_t a; } U4;
typedef struct { double a; } U8;
typedef struct { int32_t a, b, c; } U12;
typedef struct { int64_t a, b, c; } U24;

EKSPOR U1 tambah1(U1 v) { v.a += 1; return v; }
EKSPOR U2 tambah2(U2 v) { v.a += 1; return v; }
EKSPOR U3 tambah3(U3 v) { v.a += 1; v.b += 2; v.c += 3; return v; }
EKSPOR U4 tambah4(U4 v) { v.a += 1; return v; }
EKSPOR U8 tambah8(U8 v) { v.a += 0.5; return v; }
EKSPOR U12 tambah12(U12 v) { v.a += 1; v.b += 2; v.c += 3; return v; }
EKSPOR U24 tambah24(U24 v) { v.a += 1; v.b += 2; v.c += 3; return v; }

/* Argumen ke-5 dan seterusnya lewat tumpukan. */
EKSPOR int64_t jumlah(int64_t x, U4 a, U12 b, U8 c, U24 d, U2 e)
{
    return x + a.a + b.c + (int64_t)c.a + d.c + e.a;
}

/* Bulat sempit bertanda, termasuk lewat tumpukan, dan hasil sempit. */
EKSPOR int64_t sempit(int8_t a, int16_t b, int32_t c, int8_t d, int16_t e)
{
    return (int64_t)a + b + c + d + e;
}
EKSPOR int8_t negatif8(int8_t v) { return (int8_t)-v; }
EKSPOR int16_t negatif16(int16_t v) { return (int16_t)-v; }
