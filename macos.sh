#!/usr/bin/env bash
# macOS keyboard / trackpad preferences. Safe to re-run.
# Some settings only fully apply after logging out and back in.
set -euo pipefail

# --- Key repeat ------------------------------------------------------------------
# Fastest values the System Settings sliders allow
defaults write -g InitialKeyRepeat -int 15 # delay until repeat (15 = 225ms)
defaults write -g KeyRepeat -int 2         # repeat rate (2 = 30ms)
# Hold a key to repeat it instead of showing the accent picker (vim hjkl)
defaults write -g ApplePressAndHoldEnabled -bool false
# The prefs above are only read at login; push the same values (in ns) to the
# live HID event system so they apply immediately.
hidutil property --set '{"HIDKeyRepeat":30000000,"HIDInitialKeyRepeat":225000000}' >/dev/null

# --- Text input ------------------------------------------------------------------
defaults write -g NSAutomaticCapitalizationEnabled -bool true
defaults write -g NSAutomaticPeriodSubstitutionEnabled -bool true

# --- Swap Control <-> fn/Globe on the built-in keyboard ----------------------------
# HID usage codes:
#   0x7000000E0 Left Control      0x7000000E4 Right Control
#   0xFF00000003 fn               0xFF0100000003 fn/Globe (Apple vendor page)
# Apple Silicon built-in keyboards report VendorID 0 / ProductID 0 -> key "0-0-0".
L_CTRL=30064771296
R_CTRL=30064771300
FN=1095216660483
FN_GLOBE=280379760050179

map() { echo "{HIDKeyboardModifierMappingSrc=$1;HIDKeyboardModifierMappingDst=$2;}"; }
defaults -currentHost write -g com.apple.keyboard.modifiermapping.0-0-0 -array \
  "$(map $L_CTRL $FN)" \
  "$(map $R_CTRL $FN)" \
  "$(map $FN $R_CTRL)" \
  "$(map $FN_GLOBE $L_CTRL)"

# Apply now as well (the defaults above take over from the next login)
hidutil property --matching '{"VendorID":0,"ProductID":0}' --set "{\"UserKeyMapping\":[
  {\"HIDKeyboardModifierMappingSrc\":$L_CTRL,\"HIDKeyboardModifierMappingDst\":$FN},
  {\"HIDKeyboardModifierMappingSrc\":$R_CTRL,\"HIDKeyboardModifierMappingDst\":$FN},
  {\"HIDKeyboardModifierMappingSrc\":$FN,\"HIDKeyboardModifierMappingDst\":$R_CTRL},
  {\"HIDKeyboardModifierMappingSrc\":$FN_GLOBE,\"HIDKeyboardModifierMappingDst\":$L_CTRL}
]}" >/dev/null

# --- Trackpad (these match macOS defaults; kept so they're explicit) --------------
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool false               # no tap-to-click
defaults write com.apple.AppleMultitouchTrackpad TrackpadRightClick -bool true      # two-finger right click
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool false

echo "Done. Log out and back in for key repeat / modifier changes to fully apply."
