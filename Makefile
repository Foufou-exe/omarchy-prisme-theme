.PHONY: ci

# The local check: palette, contrast and wallpapers, readable config files, no
# file that a theme installed from a repo would lose, and the catalogue preview.
ci:
	omarchy agent look theme "$(CURDIR)"
	python3 -I -c 'import sys, tomllib; tomllib.load(open(sys.argv[1], "rb"))' shell.toml
	jq empty vscode-theme.json
	@found=$$(find . -maxdepth 1 \( -name '*.lua' -o -name alacritty.toml -o -name foot.ini -o -name ghostty.conf -o -name kitty.conf -o -name vscode.json -o -type l \)); \
	if [ -n "$$found" ]; then echo "Ignored on install: $$found"; exit 1; fi
	@size=$$(magick identify -format '%w %h' preview.png 2>/dev/null) || { echo "preview.png is missing"; exit 1; }; \
	set -- $$size; \
	if [ $$1 -lt 1000 ] || [ $$(($$1 * 9)) -ne $$(($$2 * 16)) ]; then echo "preview.png must be 16:9 and at least 1000 px wide, got $${1}x$$2"; exit 1; fi
