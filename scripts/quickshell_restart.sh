#!/usr/bin/env bash

# Define our Intel-forcing variables for safety
export __NV_PRIME_RENDER_OFFLOAD=0
export __GL_VENDOR_LIBRARY_NAME=mesa
export VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/intel_icd.json

# Kill any existing instances first
killall quickshell 2>/dev/null
pkill -9 awww-daemon 2>/dev/null
sleep 0.2

# 1. IMMEDIATELY START LOCK SCREEN
quickshell -p ~/.config/hypr/scripts/quickshell/Lock.qml &

# 2. Restart wallpaper daemon
awww-daemon &
sleep 0.5
~/.config/hypr/scripts/init.sh &

# 3. Launch all other components in background
quickshell -p ~/.config/hypr/scripts/quickshell/Main.qml &
quickshell -p ~/.config/hypr/scripts/quickshell/TopBar.qml &
quickshell -p ~/.config/hypr/scripts/quickshell/DynamicIsland.qml &
quickshell -p ~/.config/hypr/scripts/quickshell/AppLauncher.qml &
quickshell -p ~/.config/hypr/scripts/quickshell/ClipboardViewer.qml &

# 4. Restart focus daemon
pkill -f focus_daemon.py
python3 ~/.config/hypr/scripts/quickshell/focustime/focus_daemon.py &
