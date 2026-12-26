#!/usr/bin/env bash

echo "================================"
echo "       LINUX GAMING TOOLS"
echo "================================"

echo
echo "[SYSTEM]"
grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"'
echo "Kernel: $(uname -r)"

echo
echo "[CPU]"
grep -m1 "model name" /proc/cpuinfo | cut -d: -f2

echo
echo "[MEMORY]"
free -h

echo
echo "[GPU]"
if command -v lspci >/dev/null 2>&1; then
    lspci | grep -Ei 'VGA|3D|Display' || echo "GPU not detected"
else
    echo "Install pciutils to detect GPU"
fi

echo
echo "[STEAM]"
if command -v steam >/dev/null 2>&1; then
    echo "Steam is installed"
else
    echo "Steam not detected"
fi

echo
echo "System report complete!"
