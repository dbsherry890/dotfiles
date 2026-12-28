#!/usr/bin/env bash
# Install starship (the prompt) if missing. Runs once per machine.
command -v starship >/dev/null 2>&1 && exit 0
for b in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
  [ -x "$b" ] && exec "$b" install starship
done
echo "starship not installed: see https://starship.rs/#quick-install" >&2
