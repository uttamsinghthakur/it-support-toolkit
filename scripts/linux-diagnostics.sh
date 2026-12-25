#!/usr/bin/env bash
# Read-only Linux diagnostics for IT support tickets.
echo "=== System ==="; uname -a; [ -f /etc/os-release ] && grep PRETTY_NAME /etc/os-release
echo; echo "=== Uptime / Load ==="; uptime
echo; echo "=== CPU ==="; nproc; grep -m1 "model name" /proc/cpuinfo
echo; echo "=== Memory ==="; free -h
echo; echo "=== Disk ==="; df -h -x tmpfs -x devtmpfs
echo; echo "=== Network ==="; ip -brief address 2>/dev/null || hostname -I
echo; echo "=== Top processes (CPU) ==="; ps aux --sort=-%cpu | head -6
