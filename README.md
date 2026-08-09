# Setup

## Setting up

- Install Xcode from AppStore
- Install Homebrew
  - https://brew.sh/index_ja
- Run `setup.sh`
  - Link the shell, Vim, Git, and Herdr configuration files.
- Install packages
  - Run `brew bundle --file=./Brewfile`
- Set up GitHub
  - https://help.github.com/articles/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent/

## Mac Preferences

- General
  - Choose Dark Theme
- Dock
  - Enable "Automatically hide and show the Dock"
  - Disable "Show indicators for open applications"
  - Disable "Show recent applications in Dock"
- Keyboard
  - Key Repeat to Fast
  - Delay Until Repeat to Short
  - "Modifier Keys" > Caps Lock to Control
  - "Modifier Keys" > Globe key to Control
  - Input Source > Add Japanese and disable カタカナ
  - Input Source > Disable Live Conversion
- Trackpad
  - Disable "Look up & data detectors"
  - Enable "Tap to click"
  - "More Gestures" > Disable "Notification Center"
- Display
  - Disable "Automatically adjust brightness"
  - "Night Shift" 4:00 to 3:59 and "More Warm"
- Disable screen saver if you want
  - Create an Automator application that runs `caffeinate -d -i -u -s &`
  - Add the app to Login Item

## Dump

Run `brew bundle dump --force --file=./Brewfile` from the dotfiles directory.
