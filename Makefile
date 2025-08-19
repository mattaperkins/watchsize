PREFIX ?= /usr/local
BINDIR = $(PREFIX)/bin
MANDIR = $(PREFIX)/share/man

install:
	@echo "Installing watchsize..."
	install -Dm755 watchsize $(BINDIR)/watchsize
	install -Dm644 watchsize.1 $(MANDIR)/man1/watchsize.1
	mandb || true
	@echo "Installed watchsize to $(BINDIR)/watchsize"
	@echo "Manual page installed to $(MANDIR)/man1/watchsize.1"

uninstall:
	@echo "Uninstalling watchsize..."
	rm -f $(BINDIR)/watchsize
	rm -f $(MANDIR)/man1/watchsize.1
	mandb || true
	@echo "Uninstalled watchsize."

.PHONY: install uninstall

