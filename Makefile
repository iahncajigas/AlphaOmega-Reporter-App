.PHONY: lint macos-build test

macos-build:
	./scripts/build_macos.sh

test:
	pytest -q

lint:
	ruff format --check .
	ruff check .
