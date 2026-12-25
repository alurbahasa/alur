# Kompilator generasi 0: biner alurc dari Release `alurc-<versi>` repo ini.
VERSI_ALURC := 0.1.0-rc.5
SHA_ALURC_LINUX := e7f4bda10a38129fd36fdaea5375d4a1f330098464bf8f1d2678173a41ab87cb
SHA_ALURC_WINDOWS := 195ad9be698247820ae148c3b647a3b69d68ba6a78215fe64cde7eaa676fc38e

ALURC ?= alurc

# Uji khusus sistem operasi lain dilewati.
ifeq ($(OS),Windows_NT)
KECUALI := uji/pustaka/pustaka_proses_linux.alur
else
KECUALI := uji/pustaka/pustaka_proses.alur
endif

UJI := $(patsubst %.alur,%.uji,$(filter-out $(KECUALI),$(wildcard uji/pustaka/*.alur uji/inti/*.alur uji/target/*.alur uji/paket/*.alur uji/depan/*.alur uji/tengah/*.alur uji/turun/*.alur)))
FORMAT_SUMBER := $(wildcard sumber/*/*.alur pustaka/*.alur pustaka/*/*.alur uji/*/*.alur)

.PHONY: uji periksa-format versi-alurc sha-alurc-linux sha-alurc-windows $(UJI)

uji: $(UJI)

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
