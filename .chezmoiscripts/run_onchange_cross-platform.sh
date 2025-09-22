#!/usr/bin/env bash
tic -x <(curl https://raw.githubusercontent.com/wez/wezterm/master/termwiz/data/wezterm.terminfo)

cargo binstall --locked --no-confirm \
  cargo-bundle \
  cargo-update \
  pay-respects \
  pay-respects-module-request-ai \
  pay-respects-module-runtime-rules

gh extension install github/gh-copilot
gh extension install dlvhdr/gh-dash
gh extension install seachicken/gh-poi

gup import

PIP_REQUIRE_VIRTUALENV=false pip3 install --break-system-packages --upgrade --user \
  pynvim

uv tool install csv2md
uv tool install git-revise
uv tool install gitlint-core
uv tool install keymap-drawer
uv tool install neovim-remote
uv tool install sqlfluff
uv tool install tox
uv tool install virtualenv

pnpm add --global \
  @anthropic-ai/claude-code \
  @google/gemini-cli \
  @openai/codex \
  @vscode/vsce \
  ccmanager \
  ccstatusline \
  ccusage \
  codebuff \
  codemod \
  npm-check-updates \
  opencode-ai \
  pino-pretty \
  pm2 \
  prettier \
  sort-json \
  sort-package-json \
  sql-formatter \
  trash-cli

if hash ya 2>/dev/null; then
  ya pkg add yazi-rs/flavors:catppuccin-mocha 2>/dev/null || true
fi

rustup component add rust-analyzer
