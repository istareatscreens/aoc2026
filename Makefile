# Usage:
#   make install            # create the pixi env with the Mojo toolchain
#   make new day=N          # scaffold dayN/ from template/
#   make dayN [test=1]      # dayN/ missing: create it from template/ (no run)
#                           # dayN/ exists:  run solution.mojo (test=1 reads input/test)

MOJO := pixi run --manifest-path $(CURDIR)/pixi.toml mojo
test ?= 0

.PHONY: install new FORCE

install:
	pixi install --manifest-path $(CURDIR)/pixi.toml

new:
	@test -n "$(day)" || { echo "usage: make new day=N"; exit 1; }
	@test ! -e day$(day) || { echo "day$(day) already exists"; exit 1; }
	cp -r template day$(day)

day%: FORCE
	@if [ ! -d day$* ]; then \
		cp -r template day$* && echo "created day$* from template"; \
	else \
		cd day$* && $(MOJO) run -I .. solution.mojo $(test); \
	fi

FORCE:
