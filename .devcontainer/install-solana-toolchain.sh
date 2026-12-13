#!/usr/bin/env bash
set -euo pipefail

solana_bin="$HOME/.local/share/solana/install/active_release/bin"
path_line='export PATH="$HOME/.local/share/solana/install/active_release/bin:$PATH"'
touch "$HOME/.bashrc"
if ! grep -Fqx "$path_line" "$HOME/.bashrc"; then
  printf '\n%s\n' "$path_line" >> "$HOME/.bashrc"
fi
export PATH="$solana_bin:$HOME/.cargo/bin:$PATH"

cargo install --git https://github.com/otter-sec/anchor avm --force
NO_DNA=1 avm install 1.2.2
NO_DNA=1 avm use 1.2.2
NO_DNA=1 avm solana install 4.1.2

NO_DNA=1 solana --version
NO_DNA=1 anchor --version
