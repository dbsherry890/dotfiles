# Dotfiles (chezmoi)

Config for Mac (personal) and WSL Ubuntu (work), managed with [chezmoi](https://chezmoi.io).

| Config | Source | Where |
|--------|--------|-------|
| Shared shell base | `dot_shellrc`, `dot_aliases` | both |
| Tmux | `dot_tmux.conf` | both |
| Git | `dot_gitconfig` | both |
| Neovim | `dot_config/nvim/` | both |
| Zsh | `dot_zshrc` | Mac |
| VSCode | `private_Library/.../Code/User/` | Mac (copy to Windows by hand) |
| Bash | `dot_bashrc` | WSL |
| WezTerm | `dot_wezterm.lua` | Mac |
| Homebrew packages | `Brewfile` (auto `brew bundle`) | Mac |
| Prompt (starship) | `dot_config/starship.toml` | both |

OS-specific files are filtered in `.chezmoiignore`.

## New machine

```bash
chezmoi init --apply <this-repo-url>
```

## Daily use

```bash
chezmoi edit ~/.zshrc      # edit source, then `chezmoi apply`
chezmoi re-add             # pull in edits made directly to target files (e.g. lazy-lock.json)
chezmoi diff               # preview
chezmoi cd && git commit -am "..." && git push   # share
chezmoi update             # on the other machine: git pull + apply
```

## Per-machine files (not tracked)

- `~/.config/secrets/env.sh` — tokens, sourced by `.bashrc`
- `~/.localrc` — one-off tweaks, sourced last by `.zshrc` / `.bashrc`
- `~/.gitconfig.local` — git overrides (e.g. work email)

## VSCode on Windows

```bash
cp ~/.local/share/chezmoi/private_Library/private_Application\ Support/private_Code/User/{settings,keybindings}.json \
   /mnt/c/Users/<you>/AppData/Roaming/Code/User/
```
