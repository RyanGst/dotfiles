# dotfiles

My macOS development environment, managed with [chezmoi](https://www.chezmoi.io).
One command takes a clean Mac to a working shell, editor, and terminal.

## Set up a new Mac

Three prerequisites, then one command.

1. Install the Xcode Command Line Tools (git, clang):

   ```bash
   xcode-select --install
   ```

2. Install [Homebrew](https://brew.sh) using the command on its home page.
   It asks for your password, so it is the one step chezmoi cannot do for you.

3. Install chezmoi:

   ```bash
   /opt/homebrew/bin/brew install chezmoi
   ```

4. Clone this repo and apply it:

   ```bash
   /opt/homebrew/bin/chezmoi init --apply RyanGst/dotfiles
   ```

5. Open a new terminal window. Ghostty starts fullscreen and attaches to a tmux
   session named `lab`.

The first apply takes several minutes, most of it Homebrew and Neovim plugins.
It is safe to run again: a second apply with nothing changed does nothing.

## What `chezmoi apply` does

In this order:

| Step | Source | What happens |
| --- | --- | --- |
| 1 | `run_onchange_before_10-brew-bundle.sh.tmpl` | `brew bundle` installs everything in `Brewfile`. Re-runs when `Brewfile` changes. |
| 2 | `.chezmoiexternal.toml` | Downloads Oh My Zsh, `zsh-autosuggestions`, `zsh-syntax-highlighting`, and tpm. Oh My Zsh and tpm refresh weekly. |
| 3 | `dot_*`, `private_*` | Writes the config files into `$HOME`. |
| 4 | `run_onchange_after_20-mise-install.sh.tmpl` | `mise install` for the runtimes in `.config/mise/config.toml` (Node 22, Bun, usage). |
| 5 | `run_onchange_after_30-tmux-plugins.sh.tmpl` | tpm clones the plugins listed in `.tmux.conf`. |
| 6 | `run_onchange_after_40-bat-cache.sh.tmpl` | `bat cache --build`, so bat can find the Catppuccin Latte theme. |
| 7 | `run_once_after_50-nvim-bootstrap.sh.tmpl` | Installs Neovim plugins, then checks them out at the commits in `lazy-lock.json`. Only on a machine with no plugins yet. |
| 8 | `run_once_after_install-sqlit.sh.tmpl` | `uv tool install sqlit-tui` with DuckDB support. |

`run_onchange_` scripts re-run when the file they hash changes. `run_once_`
scripts run once per machine.

## Finish by hand

These need a secret or an account, so they are not automated. Nothing breaks
before you do them; each one turns on a feature.

1. **GitHub login.** `.gitconfig` uses `gh` as the credential helper.

   ```bash
   gh auth login
   ```

2. **Commit signing.** `.gitconfig` signs commits with
   `~/.ssh/id_ed25519_sign`. Until that key exists, the template leaves signing
   off so commits still work. Copy the key from another machine or create one:

   ```bash
   ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_sign -C "me@ryanmac.dev"
   ```

   ```bash
   echo "me@ryanmac.dev $(cat ~/.ssh/id_ed25519_sign.pub)" > ~/.ssh/allowed_signers
   ```

   Add the public key to GitHub as a **signing key**, then turn signing on:

   ```bash
   chezmoi apply ~/.gitconfig
   ```

3. **Secrets.** `.zshrc` sources `~/.secrets` when it exists. Keep API keys
   there, never in this repo. The opencode config reads `CONTEXT7_API_KEY`:

   ```bash
   echo 'export CONTEXT7_API_KEY="..."' >> ~/.secrets && chmod 600 ~/.secrets
   ```

4. **Per-directory git identities.** `.gitconfig` includes
   `~/.gitconfig-personal` for `~/Developer/ryangst/` and `~/.gitconfig-work`
   for `~/Developer/tc-rmachado/` and `~/.claude/`. Create the ones this
   machine needs; git ignores the includes that are missing.

5. **IRC certificate.** WeeChat logs in to Libera with SASL EXTERNAL and
   expects the client certificate at `~/.config/weechat/certs/libera.pem`.
   The `certs` directory is per-machine and ignored by chezmoi.

6. **Neovim language servers.** Open `nvim` once. Mason installs the LSP
   servers and formatters in the background; `:checkhealth` reports anything
   still missing.

## What is in here

| Target | Purpose |
| --- | --- |
| `~/.zshenv`, `~/.zshrc` | Homebrew env, Oh My Zsh, starship prompt, mise, fzf, aliases |
| `~/.gitconfig`, `~/.config/git/hooks`, `~/.config/delta` | identity, signing, delta pager, global hook dispatcher |
| `~/.config/nvim` | LazyVim config; see its own `README.md` |
| `~/.tmux.conf` | vim-aware pane navigation, Catppuccin Latte, tpm plugins |
| `~/Library/Application Support/com.mitchellh.ghostty/config` | Ghostty; opens straight into tmux |
| `~/.config/mise` | Node 22, Bun, usage |
| `~/.config/{bat,starship.toml,lazygit,lazydocker,sqlit}` | CLI tool settings |
| `~/.config/zed`, `~/.ideavimrc` | Zed and IdeaVim settings |
| `~/.config/opencode` | opencode model and MCP servers |
| `~/.config/weechat`, `~/.local/share/weechat` | IRC client and its `go.py` / `vimode.py` scripts |
| `~/.local/bin/ide` | opens a tmux window: Neovim, an agent pane (`claude --ide`, or `-o` for opencode), a shell |
| `~/.local/bin/git-prune-stale` | deletes merged branches without open PRs; dry-run unless `--yes` |

Repo-only files (`README.md`, `Brewfile`, `Brewfile.optional`) are listed in
`.chezmoiignore` and never copied into `$HOME`.

### Packages

`Brewfile` holds what the configs need to load without errors, plus every app
that has a config in this repo. `Brewfile.optional` holds tools that `.zshrc`
only references (Deno, pnpm, Zig, AWS CLI, Docker Desktop, IntelliJ, and the
Neovim image-preview helpers). Install those per machine:

```bash
brew bundle --file="$(chezmoi source-path)/Brewfile.optional"
```

To add a package, add a line to `Brewfile` and run `chezmoi apply`.

### Global git hooks

`core.hooksPath` points every repository at `~/.config/git/hooks`. Each hook
there is a symlink to `hook-dispatcher`, which runs the repository's own hook
of the same name if it has one. Its `prepare-commit-msg` step also appends a
"Generated with Claude Code" trailer and `Co-Authored-By: Claude` to **every**
commit message on the machine, including commits typed by hand.

## Day to day

Edit a managed file through chezmoi, so the source and `$HOME` stay in sync:

```bash
chezmoi edit --apply ~/.zshrc
```

Or edit the live file, then pull the change back into the source:

```bash
chezmoi re-add
```

Review what an apply would change before running it:

```bash
chezmoi diff
```

Pull the latest from GitHub and apply:

```bash
chezmoi update
```

Jump to the source directory to commit and push:

```bash
chezmoi cd
```

## Troubleshooting

| Symptom | Fix |
| --- | --- |
| `chezmoi apply` stops at "Homebrew is not installed" | Do step 2 of the setup, then apply again. |
| Commits fail with a signing error | The signing key path changed or the key is gone. `chezmoi apply ~/.gitconfig` re-checks it. |
| tmux starts with no theme or status plugins | `~/.tmux/plugins/tpm/bin/install_plugins`, or `prefix + I` inside tmux. |
| `bat` prints "Unknown theme 'Catppuccin Latte'" | `bat cache --build` |
| A `run_once_` script needs to run again | `chezmoi state delete-bucket --bucket=scriptState`, then `chezmoi apply`. |
| Oh My Zsh or tpm is stale | `chezmoi apply --refresh-externals` |
