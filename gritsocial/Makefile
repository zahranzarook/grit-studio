.PHONY: install dev build check clean

install:
	./gritsocial_oc_install

dev:
	./gritsocial

build:
	./build_app

check:
	go vet ./...
	cd web && npm run typecheck

clean:
	rm -rf bin
