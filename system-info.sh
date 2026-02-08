#!/bin/bash
# system-info.sh - System information script
echo "=== System Information ==="
echo "Hostname: $(hostname)"
echo "Operating System: $(lsb_release -d | cut -f2)"
echo "Kernel Version: $(uname -r)"
echo "Architecture: $(uname -m)"
echo "IP Address: $(hostname -I | cut -d' ' -f1)"
echo "Uptime: $(uptime -p)"
echo "Today is: $(date)"
echo "Current user: $USER"
echo "Working directory: $(pwd)"
echo "Home directory: $HOME"
