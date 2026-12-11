#!/bin/bash
# macOS preferences. Re-runs when this file changes.
# Most need Finder/Dock restarted (done below); keyboard and trackpad need a log out.
set -euo pipefail

# --- Keyboard ---------------------------------------------------------------
# Fastest key repeat and shortest delay before it starts (System Settings max)
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
# F1–F12 act as function keys; media keys need Fn
defaults write NSGlobalDomain com.apple.keyboard.fnState -bool true

# --- Text input: no autocorrect, no auto punctuation/capitals ---------------
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false   # straight quotes
# Tab moves through all controls in dialogs, not just text fields
defaults write NSGlobalDomain AppleKeyboardUIMode -int 2

# --- Trackpad (built-in and Bluetooth) --------------------------------------
# Tap to click (physical click keeps working) and three-finger drag;
# swipes between spaces/apps move to four fingers so they don't clash with drag.
for d in com.apple.AppleMultitouchTrackpad com.apple.driver.AppleBluetoothMultitouch.trackpad; do
  defaults write "$d" Clicking -bool true
  defaults write "$d" TrackpadThreeFingerDrag -bool true
  defaults write "$d" TrackpadThreeFingerHorizSwipeGesture -int 0
  defaults write "$d" TrackpadThreeFingerVertSwipeGesture -int 0
  defaults write "$d" TrackpadFourFingerHorizSwipeGesture -int 2
  defaults write "$d" TrackpadFourFingerVertSwipeGesture -int 2
done
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# --- Appearance ---------------------------------------------------------------
defaults write NSGlobalDomain AppleInterfaceStyle -string Dark
defaults write NSGlobalDomain AppleShowScrollBars -string Always
# Save and print dialogs open expanded; new documents save to disk, not iCloud
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# --- Dock ---------------------------------------------------------------------
defaults write com.apple.dock tilesize -int 89
defaults write com.apple.dock show-recents -bool false
# Only running apps, plus Finder, Downloads and Trash (Finder and Trash are always there)
defaults write com.apple.dock persistent-apps -array
defaults write com.apple.dock persistent-others -array "
<dict>
  <key>tile-type</key><string>directory-tile</string>
  <key>tile-data</key><dict>
    <key>file-label</key><string>Downloads</string>
    <key>file-data</key><dict>
      <key>_CFURLString</key><string>file://$HOME/Downloads/</string>
      <key>_CFURLStringType</key><integer>15</integer>
    </dict>
    <key>arrangement</key><integer>2</integer>
    <key>displayas</key><integer>0</integer>
    <key>showas</key><integer>1</integer>
  </dict>
</dict>"

# --- Finder -------------------------------------------------------------------
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true
defaults write com.apple.finder FXDefaultSearchScope -string SCcf          # search current folder
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv         # list view
defaults write com.apple.finder _FXSortFoldersFirst -bool true
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
defaults write com.apple.finder NewWindowTarget -string PfHm              # new window: home
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/"
chflags nohidden "$HOME/Library"
# No .DS_Store on network and USB drives
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# --- Screenshots: to the clipboard, PNG; a file goes to Downloads if saved from the preview
defaults write com.apple.screencapture target -string clipboard
defaults write com.apple.screencapture location -string "$HOME/Downloads"
defaults write com.apple.screencapture type -string png

# --- Lock: password right after sleep or screen saver -----------------------
if ! sysadminctl -screenLock status 2>&1 | grep -q immediate; then
  echo "Setting screen lock to immediate (asks for your login password)..."
  sysadminctl -screenLock immediate -password - || true
fi

killall Dock Finder SystemUIServer 2>/dev/null || true
echo "macOS defaults applied (keyboard and trackpad take effect after a log out)"
