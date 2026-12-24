# Kompilator generasi 0: biner alurc dari Release `alurc-<versi>` repo ini.
VERSI_ALURC := 0.1.0-rc.5
SHA_ALURC_LINUX := 61e285fe0a32f19d1e5de6f524854c5fadc679857ae228f149c4063ac0296c4f
SHA_ALURC_WINDOWS := 340a760e2c96cfb1a5586c8463d1833211467e92d781142ff6311d16d82590e8

ALURC ?= alurc

# Uji khusus sistem operasi lain dilewati.
ifeq ($(OS),Windows_NT)
KECUALI := uji/pustaka/pustaka_proses_linux.alur
else
KECUALI := uji/pustaka/pustaka_proses.alur
endif

UJI := $(patsubst %.alur,%.uji,$(filter-out $(KECUALI),$(wildcard uji/pustaka/*.alur uji/inti/*.alur uji/target/*.alur uji/paket/*.alur uji/depan/*.alur)))
FORMAT_SUMBER := $(wildcard sumber/*/*.alur pustaka/*.alur pustaka/*/*.alur uji/*/*.alur)

.PHONY: uji banding periksa-format versi-alurc sha-alurc-linux sha-alurc-windows $(UJI)

uji: $(UJI)

$(UJI): %.uji: %.alur
	$(ALURC) uji --pustaka-standar pustaka $<

# Kode galat tiap kasus Tipe wajib sama dengan `alurc` (nama berkas `<kode>_<ket>.alur`; `sah` = tanpa galat).
banding:
	@gagal=0; for f in uji/depan/data/tipe/*.alur; do \
	  n=$${f##*/}; harap=$${n%%_*}; if [ $$harap = sah ]; then harap=; fi; \
	  lain=$$(sed -n 's/^# alurc: *\([A-Z0-9]*\).*/\1/p' $$f); if [ -n "$$lain" ]; then harap=$$lain; fi; \
	  dapat=$$($(ALURC) periksa $$f 2>&1 | sed -n 's/^galat\[\([A-Z][0-9]*\)\].*/\1/p' | tr -d '\r\n'); \
	  if [ "$$dapat" != "$$harap" ]; then echo "beda $$f: alurc=$$dapat"; gagal=1; fi; \
	done; exit $$gagal

periksa-format:
	$(ALURC) format --periksa $(FORMAT_SUMBER)

versi-alurc:
	@echo $(VERSI_ALURC)

sha-alurc-linux:
	@echo $(SHA_ALURC_LINUX)

sha-alurc-windows:
	@echo $(SHA_ALURC_WINDOWS)
