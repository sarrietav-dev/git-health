INSTALL_DIR ?= /usr/local/bin

install:
	install -m 755 git-health $(INSTALL_DIR)/git-health

uninstall:
	rm -f $(INSTALL_DIR)/git-health
