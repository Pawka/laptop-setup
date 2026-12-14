ANSIBLE_VERSION := $(shell ansible --version 2>/dev/null)

# List of tags to be skipped separated by comma symbol. E.g.: php,bbd,etc.
SKIP_TAGS := php

.PHONY: all
all:
	@echo "Available commands:"
	@echo "  make home"
	@echo "  make work"
	@echo

.PHONY: home
home: setup sudo
	ansible-playbook -v -i '127.0.0.1' home.yml --skip-tags '$(SKIP_TAGS)'

.PHONY: work
work: setup sudo
	ansible-playbook -i '127.0.0.1' work.yml --skip-tags '$(SKIP_TAGS)'

.PHONY: setup
setup:
ifndef ANSIBLE_VERSION
	@echo "Ansible not found. Installing."
	sudo apt-get install git ansible
endif
	@echo "========================================"
	@echo "Setup is done."
	@echo "Skipping tags: $(SKIP_TAGS)"
	@echo "========================================"

# Ansible hides sudo prompts (e.g. "Tap YubiKey") and looks like it is hanging.
# Authenticate in advance, so Ansible could reuse cached sudo credentials.
.PHONY: sudo
sudo: setup
	@sudo -v
