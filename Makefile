CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5067-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5067 demo
grafico:
	./bin/ara5067 grafico assets/grafico.svg
serve:
	./bin/ara5067 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5067 demo
	./bin/ara5067 grafico /tmp/ara5067-grafico.svg
	diff assets/grafico.svg /tmp/ara5067-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5067-bin
clean:
	rm -f bin/ara5067-bin
