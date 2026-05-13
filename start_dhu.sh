#!/bin/bash

# Bismillah
# Script to launch Android Auto Desktop Head Unit (DHU) on CachyOS/Linux

echo "Starting Android Auto DHU setup..."

# 1. Port Forwarding (Links PC to Phone/Emulator)
echo "Forwarding ADB port 5277..."
/home/abuhafi/Android/Sdk/platform-tools/adb forward tcp:5277 tcp:5277

# 2. Library Paths (Fixes missing libc++ on Arch/CachyOS)
# Path to Android Studio libraries
AS_LIBS="/mnt/ollama/android/android-studio/plugins/android-ndk/resources/lldb/lib64"
# Path to Emulator libraries
EMU_LIBS="$HOME/Android/Sdk/emulator/lib64"

export LD_LIBRARY_PATH="$EMU_LIBS:$AS_LIBS:$LD_LIBRARY_PATH"

# 3. GUI Environment Fix (Forces XWayland for stability)
export QT_QPA_PLATFORM=xcb

# 4. Launch DHU
echo "Launching Desktop Head Unit..."
echo "Make sure 'Start head unit server' is active on your phone/emulator."

/home/abuhafi/Android/Sdk/extras/google/auto/desktop-head-unit

# Alhamdulillah
