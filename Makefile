# Kompilator generasi 0: biner alurc dari Release `alurc-<versi>` repo ini.
VERSI_ALURC := 0.1.0-rc.7
SHA_ALURC_LINUX := 5b9e24be9d4eb6f65bdf4681a978d86cd5631ed9068357f1c8db7561412ff535
SHA_ALURC_WINDOWS := 1920b90239d18c593f92d6842243e2f6df1d8b5da561db34f11f8754228f5ec6

ALURC ?= alurc

# Uji khusus sistem operasi lain dilewati.
ifeq ($(OS),Windows_NT)
KECUALI := uji/pustaka/pustaka_proses_linux.alur
else
KECUALI := uji/pustaka/pustaka_proses.alur uji/format/uji_pe_jalan.alur uji/driver/uji_bangun_jalan.alur
endif

UJI := $(patsubst %.alur,%.uji,$(filter-out $(KECUALI),$(wildcard uji/pustaka/*.alur uji/inti/*.alur uji/target/*.alur uji/paket/*.alur uji/depan/*.alur uji/tengah/*.alur uji/turun/*.alur uji/pass/*.alur uji/kodegen/*.alur uji/format/*.alur uji/driver/*.alur)))
FORMAT_SUMBER := $(wildcard sumber/*/*.alur pustaka/*.alur pustaka/*/*.alur uji/*/*.alur)

.PHONY: bangun kemas tolok uji periksa-format versi-alurc sha-alurc-linux sha-alurc-windows $(UJI)

uji: $(UJI)

# Biner kompilator dan pustaka standarnya.
ifeq ($(OS),Windows_NT)
EXE := .exe
endif
bangun:
	mkdir -p bangun && rm -rf bangun/pustaka && cp -R pustaka bangun/
	$(ALURC) bangun sumber/driver/utama.alur --pustaka-standar pustaka -o bangun/alur$(EXE)
	bangun/alur$(EXE) --versi

# Arsip rilis Windows (Desain Skrip CI dan Rilis bagian 3). Versi = heading teratas CHANGELOG.md.
VERSI ?= $(shell grep -m1 '^\#\# \[' CHANGELOG.md | sed -n 's/^\#\# \[\([0-9][^]]*\)\].*/\1/p')
ARSIP = alur-windows-x86_64-$(VERSI)
kemas: bangun
	test -n "$(VERSI)"
	test "$$(bangun/alur$(EXE) --versi | cut -d' ' -f2)" = "$(VERSI)"
	rm -rf dist && mkdir -p dist/$(ARSIP)
	cp bangun/alur$(EXE) LICENSE README.md dist/$(ARSIP)/
	cp -R pustaka dist/$(ARSIP)/
	find dist/$(ARSIP) -name .alur -prune -exec rm -rf {} +
	cd dist && 7z a -bso0 -bsp0 $(ARSIP).zip $(ARSIP) && sha256sum $(ARSIP).zip > $(ARSIP).zip.sha256

# Tolok ukur (Desain Tolok Ukur); hasil TSV di stdout.
tolok: bangun
	mkdir -p bangun/tolok
	$(ALURC) bangun uji/tolok/ukur.alur --pustaka-standar pustaka -o bangun/tolok/ukur$(EXE)
	bangun/tolok/ukur$(EXE) bangun/alur$(EXE) pustaka bangun/tolok

$(UJI): %.uji: %.alur
	$(ALURC) uji --pustaka-standar pustaka $<

periksa-format:
	$(ALURC) format --periksa $(FORMAT_SUMBER)

versi-alurc:
	@echo $(VERSI_ALURC)

sha-alurc-linux:
	@echo $(SHA_ALURC_LINUX)

sha-alurc-windows:
	@echo $(SHA_ALURC_WINDOWS)
