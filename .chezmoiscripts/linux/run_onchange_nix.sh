#!/usr/bin/env bash
packages=(
  aws-vault
  awscli2
  bandwhich
  btop
  delta
  difftastic
  duf
  dust
  eksctl
  eza
  fzf
  ghorg
  glow
  hyperfine
  k9s
  krew
  kubecolor
  kubeswitch
  lazygit
  less
  mise
  nethogs
  nushell
  pspg
  pulumi
  sd
  speedtest-cli
  shfmt
  ssm-session-manager-plugin
  steampipe
  tealdeer
  topgrade
  xh
  yazi
)

nix profile upgrade --all

for package in "${packages[@]}"; do
  nix profile add "nixpkgs#${package}"
done

krew install krew
steampipe plugin install --progress=false aws
