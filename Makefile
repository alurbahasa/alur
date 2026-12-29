# Kompilator generasi 0: biner alurc dari Release `alurc-<versi>` repo ini.
VERSI_ALURC := 0.1.0-rc.9
SHA_ALURC_LINUX := 3ed455c2d5b9d3549ec828bc79bc2f87da768d87e48cd5c6892f6fe2f2faa157
SHA_ALURC_WINDOWS := 61c2c0d69ecd946da311a95f77854749b968be79524b31d5637838fd62159a8b

ALURC ?= alurc

# Uji khusus sistem operasi lain dilewati.
ifeq ($(OS),Windows_NT)
KECUALI := uji/pustaka/pustaka_proses_linux.alur uji/driver/uji_bangun_linux.alur
else
KECUALI := uji/pustaka/pustaka_proses.alur uji/format/uji_pe_jalan.alur uji/driver/uji_bangun_jalan.alur
endif

UJI := $(patsubst %.alur,%.uji,$(filter-out $(KECUALI),$(wildcard uji/pustaka/*.alur uji/inti/*.alur uji/target/*.alur uji/paket/*.alur uji/depan/*.alur uji/tengah/*.alur uji/turun/*.alur uji/pass/*.alur uji/kodegen/*.alur uji/format/*.alur uji/pemformat/*.alur uji/driver/*.alur)))
FORMAT_SUMBER := $(wildcard sumber/*/*.alur pustaka/*.alur pustaka/*/*.alur uji/*/*.alur)

.PHONY: bangun swakompilasi kemas tolok uji periksa-format versi-alurc sha-alurc-linux sha-alurc-windows $(UJI)

uji: $(UJI)

# Biner kompilator dan pustaka standarnya.
ifeq ($(OS),Windows_NT)
EXE := .exe
endif
bangun:
	mkdir -p bangun && rm -rf bangun/pustaka && cp -R pustaka bangun/
	$(ALURC) bangun sumber/driver/utama.alur --rilis --pustaka-standar pustaka -o bangun/alur$(EXE)
	bangun/alur$(EXE) --versi
	# Desain Skrip CI: versi pustaka standar wajib sama dengan kompilator.
	grep -q "^versi = \"$$(bangun/alur$(EXE) --versi | cut -d' ' -f2)\"" pustaka/alur.paket

# Desain Swakompilasi: alur2 (oleh alur) dan alur3 (oleh alur2) wajib sama byte demi byte.
SUMBER_UTAMA := sumber/driver/utama.alur
swakompilasi: bangun
	bangun/alur$(EXE) bangun $(SUMBER_UTAMA) --pustaka-standar pustaka -o bangun/alur2$(EXE)
	bangun/alur2$(EXE) bangun $(SUMBER_UTAMA) --pustaka-standar pustaka -o bangun/alur3$(EXE)
	cmp bangun/alur2$(EXE) bangun/alur3$(EXE)

# Arsip rilis per host (Desain Skrip CI dan Rilis bagian 3). Versi = heading teratas CHANGELOG.md.
VERSI ?= $(shell grep -m1 '^\#\# \[' CHANGELOG.md | sed -n 's/^\#\# \[\([0-9][^]]*\)\].*/\1/p')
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
	cp bangun/alur$(EXE) LICENSE README.md dist/$(ARSIP)/
	# Pustaka standar tanpa teks sumber, lalu uji pakai dari isi arsip.
	bangun/alur$(EXE) paket pustaka --pustaka-standar pustaka -o dist/$(ARSIP)/pustaka
	test -z "$$(find dist/$(ARSIP) -type f -name '*.alur')"
	dist/$(ARSIP)/alur$(EXE) bangun uji/tolok/halo.alur -o dist/halo$(EXE)
	dist/halo$(EXE)
	rm dist/halo$(EXE)
	cd dist && $(KOMPRES) $(ARSIP).$(EKSTENSI) $(ARSIP) && sha256sum $(ARSIP).$(EKSTENSI) > $(ARSIP).$(EKSTENSI).sha256

# Tolok ukur (Desain Tolok Ukur); hasil TSV di stdout.
tolok: bangun
	mkdir -p bangun/tolok
	$(ALURC) bangun uji/tolok/ukur.alur --pustaka-standar pustaka -o bangun/tolok/ukur$(EXE)
	bangun/tolok/ukur$(EXE) bangun/alur$(EXE) pustaka bangun/tolok

$(UJI): %.uji: %.alur | bangun
	bangun/alur$(EXE) uji --pustaka-standar pustaka $<

periksa-format: bangun
	bangun/alur$(EXE) format --periksa $(FORMAT_SUMBER)

versi-alurc:
	@echo $(VERSI_ALURC)

sha-alurc-linux:
	@echo $(SHA_ALURC_LINUX)

sha-alurc-windows:
	@echo $(SHA_ALURC_WINDOWS)
