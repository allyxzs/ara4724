CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4724-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4724 demo
grafico:
	./bin/ara4724 grafico assets/grafico.svg
serve:
	./bin/ara4724 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4724 demo
	./bin/ara4724 grafico /tmp/ara4724-grafico.svg
	diff assets/grafico.svg /tmp/ara4724-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4724-bin
clean:
	rm -f bin/ara4724-bin
