# Setup

## Setting up

- Install Xcode from AppStore
- Install Homebrew
  - https://brew.sh/index_ja
- Run `sh setup.sh`
  - Link the shell, Vim, Git, and Herdr configuration files.
  - Install Node (LTS via fnm, unless a default is already set), the Brewfile packages, and Vim plugins.
- Apply macOS preferences
  - Run `sh macos.sh`, then log out and back in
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
