# Don Quijote (Aventuras AD / Dinamic, MSX, cinta de dos caras) - desensamblado
#
# Cada cara trae un cargador en BASIC, siete ficheros BIN y una parte entera de la aventura. tools/modulos.py dice que trozo de la cinta es
# cada listado y en que direccion se usa.
#
# Las cintas no se distribuyen: hacen falta en la raiz, quijote_a.tsx y quijote_b.tsx.

TSX_A = quijote_a.tsx
TSX_B = quijote_b.tsx
SHA_A = 0008e44465922950cece8b9afedf3073af6e183e55e9f4a9c482efd12ad8bc2e
SHA_B = 9b3c3519b55dd92d48e8c185dc89e6f8ded32afcafd8264a009d0d03dab24100
SRC   = src
WORK  = work
W     = $(WORK)
SYMS  = tools/msx.sym
PY   ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= $(W)/web
export MSX_BIOS WORK W

MODS = arranque_a arranca_a dibuja_a ranura pantalla textos_a motor_a muda1_a dibujos_a dibujos2_a dibujos3_a muda2_a programa_a muda3_a arranque_b arranca_b dibuja_b molino_b textos_b motor_b muda1_b dibujos_b muda2_b programa_b muda3_b

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos base

all: listado verify sanity

$(TSX_A) $(TSX_B):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Don Quijote (Aventuras AD / Dinamic, 1987) para MSX, una cara por fichero."
	@echo "     sha256 cara A: $(SHA_A)"
	@echo "     sha256 cara B: $(SHA_B)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(TSX_A) $(TSX_B) tools/tsx_parse.py tools/monta_cintas.py tools/modulos.py
	@mkdir -p $(W)
	@echo "$(SHA_A)  $(TSX_A)" | shasum -a 256 -c -
	@echo "$(SHA_B)  $(TSX_B)" | shasum -a 256 -c -
	@$(PY) tools/tsx_parse.py $(TSX_A) $(W)/cinta_a --manifest >/dev/null
	@$(PY) tools/tsx_parse.py $(TSX_B) $(W)/cinta_b --manifest >/dev/null
	@$(PY) tools/monta_cintas.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $$($(PY) tools/modulos.py org $*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado, de lo escrito a mano (src/*.mano, src/variables*.txt y src/rutinas*.txt) y de los datos con formato (tools/notas_datos.py)
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables*.txt) $(wildcard $(SRC)/rutinas*.txt) $(MODS:%=$(W)/%.trace.json) tools/anota.py tools/notas_datos.py tools/aventura.py tools/partes.py tools/modulos.py
	$(PYIMG) tools/anota.py
	@touch $@

$(SRC)/%.notes: $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $$($(PY) tools/modulos.py org $*) $(W)/$*.trace.json $(SRC)/$*.notes $(SYMS) $@ "$$($(PY) tools/modulos.py titulo $*)"

.PRECIOUS: $(W)/%.trace.json $(SRC)/%.notes

listado: $(MODS:%=$(SRC)/%.asm)

# Los listados dan los trozos, y con ellos se montan las dos cintas enteras.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== las dos cintas, montadas con lo reensamblado =="
	@$(PY) tools/monta_cintas.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@for m in $(MODS); do echo "================ $$m"; \
	  $(PY) tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode && \
	  JUEGO=$$m $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm && \
	  $(PY) tools/valida_c.py $(SRC)/$$m.asm $(SRC)/$$m.notes && \
	  JUEGO=$$m ORG=$$($(PY) tools/modulos.py org $$m) TAM=$$($(PY) tools/modulos.py tam $$m) $(PY) tools/presupuesto.py $(W) $(SRC) || exit 1; done

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG), gcc y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego: listado
	$(PYIMG) -m unittest tests.test_juego -v

imagenes: cinta
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes
	$(PYIMG) tools/mapas.py $(SALIDA)

gif: cinta
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

# La aventura no tiene musica: lo unico que suena es el pitido de la BIOS (BEEP) en cada tecla (0x713F)
sonidos: cinta
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

# La base de datos entera de cada cara, en texto
base: cinta
	$(PY) tools/base.py $(W)

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
