# Setup

## Setting up

- Install Xcode from AppStore
- Install Homebrew
  - https://brew.sh/index_ja
- Run `sh setup.sh`
  - Link the shell, Vim, Git, Herdr, and Ghostty configuration files.
  - Link the portable Claude Code (`claude/`) and Codex (`codex/`) global config. Existing files are not replaced; secrets and machine-specific entries stay out of the repo.
  - Install Node (LTS via fnm, unless a default is already set), the Brewfile packages, and Vim plugins.
  - Brewfile includes Ghostty, Claude Code, Codex (npm), and Cloudflare CLI (`cf`).
- Install Antigravity CLI (`agy`) manually with its official installer (not in Homebrew). It installs to `~/.local/bin`.
- Apply macOS preferences
  - Run `sh macos.sh`, then log out and back in
  - Sets: Japanese Live Conversion off, Dock auto-hide on, Caps Lock to Control, key repeat, trackpad tap-to-click, Finder view, Stage Manager off, clock seconds.
- For a Mac that runs 24/7 (e.g. Mac mini)
  - Run `sh server.sh` (disable sleep, restart after power failure, enable Remote Login)
- Set up GitHub
  - https://help.github.com/articles/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent/

## Mac Preferences (manual)

- Keyboard
  - Input Source > Add Japanese (Romaji) and disable カタカナ
- Display
  - "Night Shift" 4:00 to 3:59 and "More Warm"

## Dump

Run `brew bundle dump --force --file=./Brewfile` from the dotfiles directory.
