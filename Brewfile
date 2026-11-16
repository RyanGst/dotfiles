# Everything the dotfiles need to load without errors, plus the apps that have
# a config tracked in this repo. Installed automatically by
# run_onchange_before_10-brew-bundle.sh.tmpl on `chezmoi apply`.
#
# Tools that are only referenced (guarded in .zshrc) live in Brewfile.optional.

# --- shell ---------------------------------------------------------------
brew "chezmoi"
brew "starship"        # prompt (.config/starship.toml)
brew "fzf"             # Ctrl-R / Ctrl-T / Alt-C, LazyVim picker
brew "eza"             # `ll` alias
brew "bat"             # `cat` alias (.config/bat)
brew "mise"            # runtime manager (.config/mise) -> node 22, bun, usage
brew "uv"              # installs sqlit-tui (run_once_after_install-sqlit.sh)

# --- git -----------------------------------------------------------------
brew "gh"              # credential helper in .gitconfig, git-prune-stale
brew "git-delta"       # core.pager in .gitconfig
brew "lazygit"         # .config/lazygit, LazyVim integration
brew "lazydocker"      # .config/lazydocker

# --- editor / terminal ---------------------------------------------------
brew "neovim"          # .config/nvim (LazyVim)
brew "ripgrep"         # LazyVim grep
brew "fd"              # LazyVim file finder
brew "tree-sitter-cli" # nvim-treesitter `main` builds parsers with it
brew "tmux"            # .tmux.conf, `ide` script
brew "weechat"         # .config/weechat
brew "opencode"        # .config/opencode, `ide --opencode`

cask "claude-code"     # `ide` default agent pane, claudecode.nvim
cask "ghostty"         # ~/Library/Application Support/com.mitchellh.ghostty
cask "zed"             # .config/zed
