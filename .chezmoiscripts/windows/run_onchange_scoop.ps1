scoop bucket add extras
scoop bucket add nerd-fonts
scoop bucket add versions

$scoopPackages = @(
  'btop'
  'dust'
  'eza'
  'gcc'
  'gcloud'
  'ghorg'
  'git-filter-repo'
  'krew'
  'kubecolor'
  'make'
  'nasm'
  'neovide'
  'nerd-fonts/JetBrainsMono-NF'
  'nmap'
  'sed'
  'shfmt'
  'tealdeer'
)

scoop install $scoopPackages
scoop install neovim-nightly
