/* Host C: argumen sempit berbit atas kotor dan telusur `.pdata` (Desain DLL). */
#include <stdio.h>
#include <windows.h>

typedef long long L;

static HMODULE dll;

/* Akses tak sah di `baca`: telusuri `baca`, `telusur`, pembungkus, lalu host. */
static LONG CALLBACK tangkap(EXCEPTION_POINTERS *e)
{
    if (e->ExceptionRecord->ExceptionCode != EXCEPTION_ACCESS_VIOLATION)
        return EXCEPTION_CONTINUE_SEARCH;
    CONTEXT c = *e->ContextRecord;
    for (int bingkai = 0; bingkai < 8; bingkai++) {
        HMODULE m = NULL;
        GetModuleHandleExA(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS |
                               GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
                           (LPCSTR)c.Rip, &m);
        if (m == GetModuleHandleA(NULL))
            ExitProcess(bingkai >= 3 ? 0 : 6);
        if (m != dll)
            break;
        DWORD64 dasar;
        PRUNTIME_FUNCTION f = RtlLookupFunctionEntry(c.Rip, &dasar, NULL);
        if (f) {
            PVOID data;
            DWORD64 bingkai_awal;
            RtlVirtualUnwind(UNW_FLAG_NHANDLER, dasar, c.Rip, f, &c, &data, &bingkai_awal, NULL);
        } else if (bingkai == 0) {
            /* Fungsi daun tanpa bingkai. */
            c.Rip = *(DWORD64 *)c.Rsp;
            c.Rsp += 8;
        } else {
            break;
        }
    }
    printf("dll_batas: telusur putus\n");
    fflush(stdout);
    ExitProcess(5);
}

int main(void)
{
    dll = LoadLibraryA("dll_batas.dll");
    if (!dll)
        return 2;
    L (*s8)(L) = (void *)GetProcAddress(dll, "s8");
    L (*u16)(L) = (void *)GetProcAddress(dll, "u16");
    L (*s32)(L, L, L, L, L) = (void *)GetProcAddress(dll, "s32");
    L (*bagi8)(L, L) = (void *)GetProcAddress(dll, "bagi8");
    L (*telusur)(L *) = (void *)GetProcAddress(dll, "telusur");
    if (!s8 || !u16 || !s32 || !bagi8 || !telusur)
        return 3;
    L satu = 41;
    if (s8(0x7fffff80LL) != -128 || u16(0x12345678LL) != 0x5678 ||
        s32(0, 0, 0, 0, 0x1ffffffffLL) != -1 ||
        (signed char)bagi8(0x1100 + 100, 0x2200 + 5) != 20 || telusur(&satu) != 42) {
        printf("dll_batas: nilai salah\n");
        return 1;
    }
    AddVectoredExceptionHandler(1, tangkap);
    telusur(NULL);
    return 4;
}
