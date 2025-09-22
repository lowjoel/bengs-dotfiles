package dotfiles

import (
	"regexp"
)

for gitRepo, appName in _nvimConfigs {
	"\(_xdgConfigHomeLocal)/\(appName)": #GitRepo & {
		_gitRepo: gitRepo
	}
}

_zshGitRepos: [
	"Aloxaf/fzf-tab",
	"olets/zsh-abbr",
	"olets/zsh-window-title",
	"zdharma-continuum/fast-syntax-highlighting",
	"zsh-users/zsh-autosuggestions",
	"zsh-users/zsh-completions",
]

for gitRepo in _zshGitRepos {
	".config/zsh/\(regexp.Find("[^/]+$", gitRepo))": #GitRepo & {
		_gitRepo: gitRepo
	}
}

".config/fish/completions/nvr.fish": #File & {
	url: "https://raw.githubusercontent.com/mhinz/neovim-remote/master/contrib/completion.fish"
}
".local/bin/cht": #ExecutableFile & {
	url: "https://cht.sh/:cht.sh"
}
"repos/git-fuzzy": #GitRepo & {
	_gitRepo: "bigH/git-fuzzy"
}
"repos/neovide": #GitRepo & {
	_gitRepo: "neovide/neovide"
}

{
	darwin: {
		".config/tmux/plugins/tpm": #GitRepo & {
			_gitRepo: "tmux-plugins/tpm"
		}
		".config/kitty/neighboring_window.py": #File & {
			url: "https://raw.githubusercontent.com/mrjones2014/smart-splits.nvim/master/kitty/neighboring_window.py"
		}
		".config/kitty/relative_resize.py": #File & {
			url: "https://raw.githubusercontent.com/mrjones2014/smart-splits.nvim/master/kitty/relative_resize.py"
		}
		".warp/themes/catppuccin-mocha.yml": #File & {
			url: "https://raw.githubusercontent.com/catppuccin/warp/refs/heads/main/themes/catppuccin_mocha.yml"
		}
	}
	linux: darwin & {
		".local/bin/lmn": #ArchiveFile & {
			path: "lemonade"
			url:  "https://github.com/lemonade-command/lemonade/releases/download/v1.1.1/lemonade_linux_amd64.tar.gz"
		}
	}
	windows: {
		".config/fish/completions/bat.fish": #ArchiveFile & {
			path:            "autocomplete/bat.fish"
			stripComponents: 1
			url:             "https://github.com/sharkdp/bat/releases/download/v0.25.0/bat-v0.25.0-x86_64-unknown-linux-musl.tar.gz"
		}
		".local": #Archive & {
			include: ["bin/protoc.exe", "include/**"]
			url: "https://github.com/protocolbuffers/protobuf/releases/download/v32.1/protoc-32.1-win64.zip"
		}
		".local/bin/switcher.exe": #File & {
			url: "https://github.com/danielfoehrKn/kubeswitch/releases/download/0.9.3/switcher_windows_amd64.exe"
		}
		".local/bin/lmn.exe": #ArchiveFile & {
			path: "lemonade.exe"
			url:  "https://github.com/lemonade-command/lemonade/releases/download/v1.1.1/lemonade_windows_amd64.zip"
		}
	}
}[_os]

if _os != "darwin" {
	".config/fish/completions/eza.fish": #File & {
		url: "https://raw.githubusercontent.com/eza-community/eza/main/completions/fish/eza.fish"
	}
	".config/fish/completions/tldr.fish": #File & {
		url: "https://raw.githubusercontent.com/dbrgn/tealdeer/main/completion/fish_tealdeer"
	}
	".local/bin/batman": #ArchiveFile & {
		executable: true
		path:       "bin/batman"
		url:        "https://github.com/eth-p/bat-extras/releases/download/v2024.08.24/bat-extras-2024.08.24.zip"
	}
	".local/bin/batgrep": #ArchiveFile & {
		executable: true
		path:       "bin/batgrep"
		url:        "https://github.com/eth-p/bat-extras/releases/download/v2024.08.24/bat-extras-2024.08.24.zip"
	}

}

_broot_config_home: {
	darwin:  "broot"
	linux:   "broot"
	windows: "dystroy/broot/config"
}[_os]

"\(_xdgConfigHomeRoaming)/\(_broot_config_home)/skins/catppuccin-mocha.hjson": #File & {
	url: "https://raw.githubusercontent.com/Canop/broot/main/resources/default-conf/skins/catppuccin-mocha.hjson"
}

_btop_config_home: {
	darwin:  ".config"
	linux:   ".config"
	windows: "scoop/persist"
}[_os]

"\(_btop_config_home)/btop/themes/catppuccin_mocha.theme": #File & {
	url: "https://raw.githubusercontent.com/catppuccin/btop/main/themes/catppuccin_mocha.theme"
}

_k9s_config_home: (#XdgConfigHome & {
	darwin:  "Library/Application Support"
	windows: "AppData/Local"
})[_os]

"\(_k9s_config_home)/k9s/skins/catppuccin-mocha.yaml": #File & {
	url: "https://raw.githubusercontent.com/catppuccin/k9s/refs/heads/main/dist/catppuccin-mocha.yaml"
}

"\(_xdgConfigHomeRoaming)/lazygit/mocha-lavender.yml": #File & {
	url: "https://raw.githubusercontent.com/catppuccin/lazygit/main/themes-mergable/mocha/lavender.yml"
}
