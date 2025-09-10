SHELL := /bin/bash
BIN_DIR := $(HOME)/bin
LINK_GLOB := *-local

.PHONY: setup
setup:
	@echo "Creating symlinks for executables matching '$(LINK_GLOB)' in $(CURDIR) -> $(BIN_DIR)"
	@mkdir -p "$(BIN_DIR)"
	@shopt -s nullglob; \
	for f in $(LINK_GLOB); do \
	  if [ -f "$$f" ] && [ -x "$$f" ]; then \
	    ln -snf "$(CURDIR)/$$f" "$(BIN_DIR)/$$f" && echo "Linked: $(BIN_DIR)/$$f -> $(CURDIR)/$$f"; \
	  fi; \
	done
