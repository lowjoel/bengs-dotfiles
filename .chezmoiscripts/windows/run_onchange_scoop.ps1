scoop bucket add extras
scoop bucket add nerd-fonts
scoop bucket add versions

$scoopPackages = @(
  'btop'
  'dos2unix'
  'dust'
  'eza'
  'gcc'
  'gcloud'
  'ghorg'
  'git-filter-repo'
  'goneovim'
  'jwt-cli'
  'krew'
  'kubecolor'
  'make'
  'miller'
  'miniserve'
  'nasm'
  'navi'
  'neovide'
  'nerd-fonts/JetBrainsMono-NF'
  'nmap'
  'poppler'
  'sed'
  'shfmt'
  'tealdeer'
  'tere'
  'unar'
  'usql'
  'walk'
)

scoop install $scoopPackages
scoop install neovim-nightly
