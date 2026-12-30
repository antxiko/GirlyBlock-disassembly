# Girly Block (The Links, MSX2) - desensamblado
#
# MegaROM de 128 KB con mapper ASCII de 16 KB: 8 bancos. El 0 se queda fijo en 0x4000 y los demas se turnan en 0x8000. Solo llevan programa el
# 0 y el principio del 1; lo demas son datos. Cada banco es un listado con su org, y los ocho juntos dan la ROM byte a byte.
# Orden: trazar los dos bancos con codigo a la vez (tools/bancos.py) -> generar los listados -> reensamblar y comparar -> lo que el
# reensamblado NO cubre. La ROM no se distribuye: hace falta en la raiz como girlyblock.rom; `make comprueba` mira su sha256.

ROM    = girlyblock.rom
SHA    = 19c35b10615e3532d4e30b442cf741cb9593d2c7b27648d70afc8527aac07ad9
SRC    = src
WORK   = work
BANCOS = 0 1 2 3 4 5 6 7
export WORK

all: listado verify sanity

$(ROM):
	@echo "Falta $(ROM), y este repositorio NO lo distribuye: Girly Block (The Links, 1988) para MSX2, 131072 bytes."
	@echo "sha256 $(SHA)"
	@false

comprueba: $(ROM)
	@echo "$(SHA)  $(ROM)" | sha256sum -c -

trace: $(ROM)
	@mkdir -p $(WORK)
	python3 tools/bancos.py

listado: trace
	@for b in $(BANCOS); do \
	  python3 tools/mkasm.py $(WORK)/b$$b.bin `python3 tools/bancos.py org $$b` $(WORK)/b$$b.trace.json $(SRC)/b$$b.notes $(WORK)/msx.sym \
	        $(SRC)/girlyblock_b$$b.asm "`python3 tools/bancos.py titulo $$b`" || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: los ocho listados, reensamblados y pegados, son la ROM.
verify: $(ROM)
	@for b in $(BANCOS); do \
	  pasmo --bin $(SRC)/girlyblock_b$$b.asm $(WORK)/b$$b.out.bin 2>$(WORK)/pasmo.err || { echo "FALLO: banco $$b"; head -20 $(WORK)/pasmo.err; exit 1; }; \
	done
	@cat $(foreach b,$(BANCOS),$(WORK)/b$(b).out.bin) > $(WORK)/reensamblada.rom
	@echo "$(SHA)  $(WORK)/reensamblada.rom" | sha256sum -c -
	@echo "OK: reproducible byte a byte"

# Lo que el reensamblado NO puede cazar: que unos datos se lean como codigo, o que quede un byte sin explicar.
sanity: trace
	@python3 tools/comprueba.py
	@echo "== ni un byte sin explicar =="
	@python3 tools/presupuesto.py > $(WORK)/presupuesto.txt; tail -1 $(WORK)/presupuesto.txt
	@python3 tools/presupuesto.py > /dev/null

densidad:
	@for b in 0 1; do echo "-- banco $$b"; python3 tools/densidad.py $(SRC)/girlyblock_b$$b.asm | tail -2; done

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la ROM: PIL, numpy y lameenc (el python de Programs), gcc y las ROM de un MSX2 (variable MSX2_ROMS)
# ---------------------------------------------------------------------------
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe

test:
	@python3 -m unittest tests.test_listado tests.test_web
	@$(PYIMG) -m unittest tests.test_juego

imagenes: $(ROM)
	$(PYIMG) tools/imagenes.py $(WORK)/web/img

gif: $(ROM)
	$(PYIMG) tools/escenas.py $(WORK)/web/gif

musica: $(ROM)
	$(PYIMG) tools/sonidos.py $(WORK)/web/audio

.PHONY: all comprueba trace listado verify sanity densidad test imagenes gif musica

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
