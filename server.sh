#!/bin/sh
# Settings for a Mac that runs 24/7 (e.g. Mac mini). Requires sudo.

set -eu

# Never sleep the system or disks; only turn the display off
sudo pmset -a sleep 0 disksleep 0 displaysleep 10
# Start up automatically after a power failure
sudo pmset -a autorestart 1
# Wake for network access
sudo pmset -a womp 1
# No Power Nap wakeups
sudo pmset -a powernap 0

# No screen saver (screen lock is turned off in System Settings > Lock Screen)
defaults -currentHost write com.apple.screensaver idleTime -int 0

# Remote Login (SSH)
if ! sudo systemsetup -setremotelogin on; then
  echo "Could not enable Remote Login. Turn it on in System Settings > General > Sharing." >&2
fi

pmset -g custom
