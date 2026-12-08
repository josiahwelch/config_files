#!/usr/bin/env bash
# Sets up Vim + LSP (C/C++, Python, Bash) on Linux or macOS.
#   Linux: apt (Debian/Ubuntu), dnf (Fedora), or pacman (Arch)
#   macOS: Homebrew (https://brew.sh) must already be installed
# Copy your ~/.vimrc over separately; this script does not touch it.
# Safe to run more than once.
set -euo pipefail

BIN="$HOME/.local/bin"
mkdir -p "$BIN"

if [ "$(uname -s)" = "Darwin" ]; then
	if ! command -v brew >/dev/null; then
		echo "Install Homebrew first: https://brew.sh" >&2
		exit 1
	fi
	echo "==> Homebrew packages"
	brew install vim git llvm pipx shellcheck bash-language-server
	# Homebrew's llvm isn't on PATH by default; expose just clangd.
	ln -sf "$(brew --prefix llvm)/bin/clangd" "$BIN/clangd"
	echo "==> pylsp"
	pipx install --force 'python-lsp-server[pyflakes,pycodestyle]'
elif command -v apt-get >/dev/null; then
	echo "==> apt packages"
	sudo apt-get update -q
	sudo apt-get install -y -q vim git clangd \
		python3-pylsp python3-pyflakes python3-pycodestyle python3-jedi \
		shellcheck nodejs npm
	echo "==> bash-language-server"
	npm install -g --prefix "$HOME/.local" --silent bash-language-server
elif command -v dnf >/dev/null; then
	echo "==> dnf packages"
	sudo dnf install -y vim-enhanced git clang-tools-extra \
		python3-lsp-server python3-pyflakes python3-pycodestyle python3-jedi \
		ShellCheck nodejs npm
	echo "==> bash-language-server"
	npm install -g --prefix "$HOME/.local" --silent bash-language-server
elif command -v pacman >/dev/null; then
	echo "==> pacman packages"
	sudo pacman -S --needed --noconfirm vim git clang \
		python-lsp-server python-pyflakes python-pycodestyle python-jedi \
		shellcheck bash-language-server
else
	echo "Unsupported system: need apt, dnf, pacman, or macOS with Homebrew." >&2
	exit 1
fi

echo "==> yegappan/lsp Vim plugin"
lspdir="$HOME/.vim/pack/downloaded/start/lsp"
if [ -d "$lspdir/.git" ]; then
	git -C "$lspdir" pull -q
else
	mkdir -p "$(dirname "$lspdir")"
	git clone -q --depth 1 https://github.com/yegappan/lsp "$lspdir"
fi
vim -u NONE -es -c "helptags $lspdir/doc" -c q || true

case ":$PATH:" in
	*":$BIN:"*) path_ok=1 ;;
	*) path_ok=0 ;;
esac
export PATH="$BIN:$PATH"
echo
echo "Done. Versions:"
vim --version | head -1
clangd --version | head -1
pylsp --version
echo "bash-language-server $(bash-language-server --version)"
if [ "$path_ok" = 0 ]; then
	echo
	echo "NOTE: add ~/.local/bin to your PATH (in ~/.bashrc or ~/.zshrc):"
	# shellcheck disable=SC2016
	echo '  export PATH="$HOME/.local/bin:$PATH"'
fi
