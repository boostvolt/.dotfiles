.PHONY: install dry-run check

install: check
	stow --verbose --restow --target="$(HOME)" .

dry-run: check
	stow --simulate --verbose --restow --target="$(HOME)" .

check:
	for f in .config/fish/config.fish .config/fish/functions/*.fish; do fish --no-execute "$$f" || exit 1; done
