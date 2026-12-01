.PHONY: all
all: build

.PHONY: build
build: corne-left.uf2 corne-right.uf2

corne-left.uf2 corne-right.uf2: config/* zephyr/* build.yaml compose.yaml
	@echo "Building zmk-config-corne"
	@docker compose run --rm build

.PHONY: keymap
keymap:
	@mkdir -p keymap-drawer
	$(KEYMAP) -c keymap_drawer.config.yaml parse -z config/corne.keymap \
		-c 12 -o keymap-drawer/corne.yaml
	$(KEYMAP) -c keymap_drawer.config.yaml draw keymap-drawer/corne.yaml \
		-o keymap-drawer/corne.svg
