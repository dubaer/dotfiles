PACKAGES := git home icons kitty nvim shell vim xresources
STOW := stow
STOW_FLAGS := --target=$(HOME) --no-folding

.PHONY: dry-run install restow uninstall

dry-run:
	$(STOW) $(STOW_FLAGS) --simulate --verbose=2 $(PACKAGES)

install:
	$(STOW) $(STOW_FLAGS) $(PACKAGES)

restow:
	$(STOW) $(STOW_FLAGS) --restow $(PACKAGES)

uninstall:
	$(STOW) $(STOW_FLAGS) --delete $(PACKAGES)
