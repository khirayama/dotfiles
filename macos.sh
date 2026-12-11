#!/bin/sh
# Apply macOS preferences. Log out and back in afterwards for everything to take effect.

set -eu

# Appearance
defaults write -g AppleInterfaceStyle -string Dark

# Keyboard
defaults write -g KeyRepeat -int 2
defaults write -g InitialKeyRepeat -int 15

# Caps Lock -> Control (per keyboard: 0-0-0 is generic, 13364-480-0 is the external keyboard)
for kbd in 0-0-0 13364-480-0; do
  defaults -currentHost write -g "com.apple.keyboard.modifiermapping.$kbd" -array \
    '<dict><key>HIDKeyboardModifierMappingSrc</key><integer>30064771129</integer><key>HIDKeyboardModifierMappingDst</key><integer>30064771300</integer></dict>'
done

# Japanese input: disable Live Conversion
defaults write com.apple.inputmethod.Kotoeri JIMPrefLiveConversionKey -bool false

# Dock
defaults write com.apple.dock autohide -bool true

# Trackpad: tap to click, disable Force Click
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write -g com.apple.mouse.tapBehavior -int 1
defaults write -g com.apple.trackpad.forceClick -bool false

# Finder
defaults write com.apple.finder FXPreferredViewStyle -string clmv
defaults write com.apple.finder ShowHardDrivesOnDesktop -bool false
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool true
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool true

# Desktop & Dock: Stage Manager off, no margins for tiled windows
defaults write com.apple.WindowManager GloballyEnabled -bool false
defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false

# Menu bar clock: show seconds
defaults write com.apple.menuextra.clock ShowSeconds -bool true

killall Dock Finder SystemUIServer 2>/dev/null || true

echo "macOS preferences applied. Log out and back in to apply keyboard and trackpad changes."
