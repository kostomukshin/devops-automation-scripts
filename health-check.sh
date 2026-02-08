#!/bin/bash

echo "=== System Health Check Report ==="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime)"
echo
echo "=== Disk Usage ==="
df -h
echo
echo "=== Memory Usage ==="
free -h
echo
echo "=== CPU Info ==="
cat /proc/cpuinfo | grep "model name" | head -1
echo "CPU Cores: $(nproc)"
echo
echo "=== Load Average ==="
cat /proc/loadavg
echo
echo "=== Top 5 Processes by CPU ==="
ps aux --sort=-%cpu | head -6
echo
echo "=== Network Connectivity ==="
ping -c 2 8.8.8.8 >/dev/null 2>&1 && echo "Internet: OK" || echo "Internet: FAILED"
echo "=== Load Average ==="
cat /proc/loadavg

echo "=== Network Connections ==="
ss -tuln | head -10

echo "=== Service Status ==="
systemctl status ssh --no-pager -l
