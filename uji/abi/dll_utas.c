/* Host C: fungsi `ekspor_sistem` dipanggil serentak oleh banyak utas (Desain DLL). */
#include <stdio.h>
#include <windows.h>

#define UTAS 8
#define PUTARAN 2000

typedef long long (*JumlahDaftar)(long long);
typedef double (*Campur)(long long, double, long long, double, long long, double);

static JumlahDaftar jumlah_daftar;
static Campur campur;
static HANDLE mulai;
static volatile LONG salah;

static DWORD WINAPI kerja(LPVOID arg)
{
    long long t = (long long)(INT_PTR)arg;
    WaitForSingleObject(mulai, INFINITE);
    for (long long i = 0; i < PUTARAN; i++) {
        long long n = 100 + (t * 37 + i) % 900;
        if (jumlah_daftar(n) != n * (n - 1) / 2)
            InterlockedIncrement(&salah);
        double harap = (double)(t + 2 * i + 3 * n) + 4 * 0.5 + 5.0 * (double)(t + i) + 6 * 0.25;
        if (campur(t, (double)i, n, 0.5, t + i, 0.25) != harap)
            InterlockedIncrement(&salah);
    }
    return 0;
}

int main(void)
{
    HMODULE h = LoadLibraryA("dll_ekspor.dll");
    if (!h)
        return 2;
    jumlah_daftar = (JumlahDaftar)(void *)GetProcAddress(h, "jumlah_daftar");
    campur = (Campur)(void *)GetProcAddress(h, "campur");
    mulai = CreateEventA(NULL, TRUE, FALSE, NULL);
    if (!jumlah_daftar || !campur || !mulai)
        return 3;
    HANDLE utas[UTAS];
    for (int t = 0; t < UTAS; t++) {
        utas[t] = CreateThread(NULL, 0, kerja, (LPVOID)(INT_PTR)t, 0, NULL);
        if (!utas[t])
            return 4;
    }
    SetEvent(mulai);
    WaitForMultipleObjects(UTAS, utas, TRUE, INFINITE);
    if (salah) {
        printf("dll_utas: %ld salah\n", salah);
        return 1;
    }
    return 0;
}
