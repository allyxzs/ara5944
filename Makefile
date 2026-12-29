CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5944-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5944 demo
grafico:
	./bin/ara5944 grafico assets/grafico.svg
serve:
	./bin/ara5944 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5944 demo
	./bin/ara5944 grafico /tmp/ara5944-grafico.svg
	diff assets/grafico.svg /tmp/ara5944-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5944-bin
clean:
	rm -f bin/ara5944-bin
