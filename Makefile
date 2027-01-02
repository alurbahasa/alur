# Seed: rilis alur terbaru, dari Release `v<versi>` repo ini.
VERSI_SEED := 0.1.0-rc.5
SHA_SEED_LINUX := bc33e4bd7147ef6bcce2b6b456ddb9fb131567d4397acc5174e356ff16c2f540
SHA_SEED_WINDOWS := eefe424ee4869d4166d0b67e1c7874364bb1d62e09d0d7df65b7f91df169213b

SEED ?= alur

# Uji khusus sistem operasi lain dilewati.
ifeq ($(OS),Windows_NT)
KECUALI := uji/pustaka/pustaka_proses_linux.alur uji/pustaka/pustaka_jalur_linux.alur uji/driver/uji_bangun_linux.alur uji/format/uji_elf_jalan.alur
else
KECUALI := uji/pustaka/pustaka_proses.alur uji/pustaka/pustaka_jalur_windows.alur uji/format/uji_pe_jalan.alur uji/driver/uji_bangun_jalan.alur
endif

UJI := $(patsubst %.alur,%.uji,$(filter-out $(KECUALI),$(wildcard uji/pustaka/*.alur uji/inti/*.alur uji/target/*.alur uji/paket/*.alur uji/depan/*.alur uji/tengah/*.alur uji/turun/*.alur uji/pass/*.alur uji/kodegen/*.alur uji/format/*.alur uji/pemformat/*.alur uji/driver/*.alur uji/lsp/*.alur)))
FORMAT_SUMBER := $(wildcard sumber/*/*.alur pustaka/*.alur pustaka/*/*.alur uji/*/*.alur)

# Butuh sumber daya PE: hanya Windows.
ifeq ($(OS),Windows_NT)
UJI += uji/driver/data/aplikasi_uji/utama.uji
endif
.PHONY: bangun swakompilasi kemas tolok uji uji-abi periksa-format versi-seed sha-seed-linux sha-seed-windows $(UJI)

uji: $(UJI)

# Biner kompilator dan pustaka standarnya.
ifeq ($(OS),Windows_NT)
EXE := .exe
endif
bangun:
	mkdir -p bangun && rm -rf bangun/pustaka && cp -R pustaka bangun/
	# Desain Swakompilasi: seed memakai pustakanya sendiri; alur0 membangun alur dengan pustaka repo.
	$(SEED) bangun sumber/driver/utama.alur -o bangun/alur0$(EXE)
	bangun/alur0$(EXE) bangun sumber/driver/utama.alur --profil rilis --pustaka-standar pustaka -o bangun/alur$(EXE)
	bangun/alur$(EXE) --versi >&2
	# Desain Ruang Lingkup bagian 5: alat dibangun alur hasil build, bukan seed.
	bangun/alur$(EXE) bangun sumber/alat/format_utama.alur --profil rilis --pustaka-standar pustaka -o bangun/alur-format$(EXE)
	bangun/alur$(EXE) bangun sumber/lsp_utama/utama.alur --profil rilis --pustaka-standar pustaka -o bangun/alur-lsp$(EXE)
	# Desain Skrip CI: versi pustaka standar wajib sama dengan kompilator.
	grep -q "^versi = \"$$(bangun/alur$(EXE) --versi | cut -d' ' -f2)\"" pustaka/alur.paket

# Desain Swakompilasi: alur2 (oleh alur) dan alur3 (oleh alur2) wajib sama byte demi byte.
SUMBER_UTAMA := sumber/driver/utama.alur
swakompilasi: bangun
	bangun/alur$(EXE) bangun $(SUMBER_UTAMA) --pustaka-standar pustaka -o bangun/alur2$(EXE)
	bangun/alur2$(EXE) bangun $(SUMBER_UTAMA) --pustaka-standar pustaka -o bangun/alur3$(EXE)
	cmp bangun/alur2$(EXE) bangun/alur3$(EXE)

# Arsip rilis per host (Desain Skrip CI dan Rilis bagian 3). Versi = heading versi pertama CHANGELOG.md.
VERSI ?= $(or $(shell grep -m1 '^\#\# \[[0-9]' CHANGELOG.md | sed -n 's/^\#\# \[\([0-9][^]]*\)\].*/\1/p'),$(shell bangun/alur$(EXE) --versi | cut -d' ' -f2))
ifeq ($(OS),Windows_NT)
PLATFORM := windows-x86_64
EKSTENSI := zip
KOMPRES := 7z a -bso0 -bsp0
else
PLATFORM := linux-x86_64
EKSTENSI := tar.gz
KOMPRES := tar -czf
endif
ARSIP = alur-$(PLATFORM)-$(VERSI)
kemas: bangun
	test -n "$(VERSI)"
	test "$$(bangun/alur$(EXE) --versi | cut -d' ' -f2)" = "$(VERSI)"
	rm -rf dist && mkdir -p dist/$(ARSIP)
	cp bangun/alur$(EXE) bangun/alur-format$(EXE) bangun/alur-lsp$(EXE) LICENSE README.md dist/$(ARSIP)/
	# Pustaka standar tanpa teks sumber, lalu uji pakai dari isi arsip.
	bangun/alur$(EXE) paket pustaka --pustaka-standar pustaka -o dist/$(ARSIP)/pustaka
	test -z "$$(find dist/$(ARSIP) -type f -name '*.alur')"
	dist/$(ARSIP)/alur$(EXE) format --periksa uji/tolok/halo.alur
	dist/$(ARSIP)/alur$(EXE) bangun uji/tolok/halo.alur -o dist/halo$(EXE)
	dist/halo$(EXE)
	rm dist/halo$(EXE)
	cd dist && $(KOMPRES) $(ARSIP).$(EKSTENSI) $(ARSIP) && sha256sum $(ARSIP).$(EKSTENSI) > $(ARSIP).$(EKSTENSI).sha256

# Tolok ukur (Desain Tolok Ukur); hasil TSV di stdout.
tolok: bangun
	mkdir -p bangun/tolok
	bangun/alur$(EXE) bangun uji/tolok/ukur.alur --pustaka-standar pustaka -o bangun/tolok/ukur$(EXE)
	bangun/tolok/ukur$(EXE) bangun/alur$(EXE) pustaka bangun/tolok

$(UJI): %.uji: %.alur | bangun
	bangun/alur$(EXE) uji --pustaka-standar pustaka $<

# Agregat `luar` Win64 terhadap DLL C (Desain Kodegen 2m); khusus Windows.
uji-abi: bangun
	mkdir -p bangun/abi
	gcc -O2 -shared -o bangun/abi/uji_abi.dll uji/abi/uji_abi.c
	for p in debug rilis; do bangun/alur$(EXE) bangun uji/abi/utama.alur --profil $$p --pustaka-standar pustaka -o bangun/abi/uji_abi$(EXE) && bangun/abi/uji_abi$(EXE) || exit 1; done
	gcc -O2 -o bangun/abi/dll_utas$(EXE) uji/abi/dll_utas.c
	for p in debug rilis; do bangun/alur$(EXE) bangun uji/abi/dll_ekspor.alur --jenis dll --profil $$p --pustaka-standar pustaka -o bangun/abi/dll_ekspor.dll && bangun/abi/dll_utas$(EXE) || exit 1; done
	gcc -O2 -o bangun/abi/dll_batas$(EXE) uji/abi/dll_batas.c
	for p in debug rilis; do bangun/alur$(EXE) bangun uji/abi/dll_batas.alur --jenis dll --profil $$p --pustaka-standar pustaka -o bangun/abi/dll_batas.dll && bangun/abi/dll_batas$(EXE) || exit 1; done

periksa-format: bangun
	bangun/alur$(EXE) format --periksa $(FORMAT_SUMBER)
	bangun/alur-format$(EXE) < uji/driver/data/format/rapi.alur | cmp - uji/driver/data/format/rapi.alur

versi-seed:
	@echo $(VERSI_SEED)

sha-seed-linux:
	@echo $(SHA_SEED_LINUX)

sha-seed-windows:
	@echo $(SHA_SEED_WINDOWS)
