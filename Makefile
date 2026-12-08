.DEFAULT_GOAL := build
PREFIX ?= $(HOME)/.global
NODE ?= node
YHWH_EL_SOURCE ?= $(firstword $(wildcard ../yhwh-el))
export YHWH_EL_SOURCE

.PHONY: run build test test-ui check install develop uninstall
build:
	$(NODE) --check app/renderer.js

run: build
	./bin/yhwh-three $(OPEN)

test: build
	$(NODE) --test test/*.test.cjs

test-ui: build
	$(NODE) test/ui.cjs

check: test test-ui

install: build
	install -Dm755 bin/yhwh-three "$(DESTDIR)$(PREFIX)/lib/yhwh-three/bin/yhwh-three"
	install -Dm644 launcher.py "$(DESTDIR)$(PREFIX)/lib/yhwh-three/launcher.py"
	install -Dm644 app/renderer.js "$(DESTDIR)$(PREFIX)/lib/yhwh-three/app/renderer.js"
	install -Dm644 share/man/man1/yhwh-three.1 "$(DESTDIR)$(PREFIX)/share/man/man1/yhwh-three.1"
	install -d "$(DESTDIR)$(PREFIX)/bin"
	@test -L "$(DESTDIR)$(PREFIX)/bin/yhwh-three" && test "$$(readlink "$(DESTDIR)$(PREFIX)/bin/yhwh-three")" = ../lib/yhwh-three/bin/yhwh-three || ln -s ../lib/yhwh-three/bin/yhwh-three "$(DESTDIR)$(PREFIX)/bin/yhwh-three"

develop: build
	install -d "$(DESTDIR)$(PREFIX)/bin" "$(DESTDIR)$(PREFIX)/share/man/man1"
	ln -s "$(CURDIR)/bin/yhwh-three" "$(DESTDIR)$(PREFIX)/bin/yhwh-three"
	ln -s "$(CURDIR)/share/man/man1/yhwh-three.1" "$(DESTDIR)$(PREFIX)/share/man/man1/yhwh-three.1"

uninstall:
	@if test -L "$(DESTDIR)$(PREFIX)/bin/yhwh-three"; then \
		target=$$(readlink "$(DESTDIR)$(PREFIX)/bin/yhwh-three"); \
		case "$$target" in ../lib/yhwh-three/bin/yhwh-three|"$(CURDIR)/bin/yhwh-three") rm "$(DESTDIR)$(PREFIX)/bin/yhwh-three";; esac; \
	fi
	@for file in bin/yhwh-three launcher.py app/renderer.js; do \
		if cmp -s "$$file" "$(DESTDIR)$(PREFIX)/lib/yhwh-three/$$file"; then rm "$(DESTDIR)$(PREFIX)/lib/yhwh-three/$$file"; fi; \
	done
	@if cmp -s share/man/man1/yhwh-three.1 "$(DESTDIR)$(PREFIX)/share/man/man1/yhwh-three.1"; then rm "$(DESTDIR)$(PREFIX)/share/man/man1/yhwh-three.1"; fi
