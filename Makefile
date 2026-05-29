PROGRAM_NAME=kalitorify
VERSION=1.29.0

DESTDIR ?=
DATA_DIR ?= /usr/share
BACKUP_DIR ?= /var/lib
DOC_DIR ?= $(DATA_DIR)/doc
PROGRAM_DIR ?= /usr/bin


install:
	install -Dm644 README.md $(DESTDIR)$(DOC_DIR)/$(PROGRAM_NAME)/README.md
	install -Dm755 kalitorify.sh $(DESTDIR)$(PROGRAM_DIR)/$(PROGRAM_NAME)
	mkdir -p $(DESTDIR)$(DATA_DIR)/$(PROGRAM_NAME)/data
	mkdir -p $(DESTDIR)$(BACKUP_DIR)/$(PROGRAM_NAME)/backups
	install -Dm644 data/* $(DESTDIR)$(DATA_DIR)/$(PROGRAM_NAME)/data

uninstall:
	rm -Rf $(DESTDIR)$(PROGRAM_DIR)/$(PROGRAM_NAME)
	rm -Rf $(DESTDIR)$(DATA_DIR)/$(PROGRAM_NAME)
	rm -Rf $(DESTDIR)$(DOC_DIR)/$(PROGRAM_NAME)
	rm -Rf $(DESTDIR)$(BACKUP_DIR)/$(PROGRAM_NAME)
