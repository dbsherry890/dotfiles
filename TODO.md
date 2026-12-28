# Config: possible changes

Candidates to revisit later. Not deployed (listed in .chezmoiignore).

## Cleanup
- [ ] kubectl omz plugin: ~105 aliases. Keep favorites in `dot_aliases`,
      drop the plugin, add cached `kubectl completion zsh`
- [ ] `brew uninstall powerlevel10k && rm ~/.p10k.zsh`
- [ ] Rex leftovers: `/Applications/Rex.app`,
      `~/Library/Application Support/{com.superlogical.rex,rex}`
- [ ] `rm -rf ~/.cache/starship-presets` (preset previews)
- [ ] Brewfile: trim the commented "your choice" entries
- [ ] Obsidian `Cheatsheets/tmux.md`: prefix is now `C-Space`,
      config path is the chezmoi one
- [ ] Obsidian `Cheatsheets/chezmoi.md`: add symlink-mode workflow

## Speed
- [ ] zsh: rebuild completion once a day (`compinit -C` + `zcompile`)
- [ ] zsh: cache `fzf --zsh` / `zoxide init` / `starship init` output
- [ ] zsh: replace oh-my-zsh with ~20 lines (history, completion,
      up-arrow search, dir stack, tab titles)

## Try
- [ ] topgrade (one-command updates; config in chezmoi)
- [ ] delta as git pager
- [ ] Starship presets (catppuccin-powerline, tokyo-night)
- [ ] nvim: new key for treesitter grow-selection (Ctrl+Space = tmux prefix)
- [ ] Tailscale: Mac + phone → SSH in, `tmux attach`

## WSL (when back at the work machine)
- [ ] Repo is public: move work-specific lines from `dot_bashrc` into
      the untracked `~/.localrc` on WSL (Jira URL, Databricks host,
      OneDrive/`win` paths, `TNS_ADMIN`, `/home/dsherry` paths). They stay
      in git history unless the history is squashed again afterwards
- [ ] `chezmoi init --apply git@github.com:dbsherry890/dotfiles.git`
      (answer yes to "work machine"); commit any `~/Dotfiles` edits first
- [ ] Switch to zsh (`sudo apt install zsh && chsh -s "$(which zsh)"`),
      then share one `.zshrc` with per-machine templating
- [ ] Windows Terminal font: a Nerd Font for the starship icons
