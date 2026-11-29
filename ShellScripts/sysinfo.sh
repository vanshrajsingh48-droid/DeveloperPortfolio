#!/usr/bin/env bash
# Author: Vansh Singh - System Information Report Script

echo "=========================================="
echo "Name: Vansh Singh | Roll No: 2601060067"
echo "Date: $(date)"
echo "=========================================="

echo "--- CPU Info ---"
sysctl -n machdep.cpu.brand_string 2>/dev/null || lscpu 2>/dev/null | head -n 5
echo "CPU Cores: $(sysctl -n hw.ncpu 2>/dev/null || nproc 2>/dev/null)"

echo "--- Memory Info ---"
if command -v free >/dev/null 2>&1; then
  free -h | awk 'NR==1 || NR==2 {print $1, $2, $3}'
else
  sysctl -n hw.memsize | awk '{printf "Total Memory: %.1f GB\n", $1/1024/1024/1024}'
  vm_stat | head -n 6
fi

echo "--- Top 3 Processes by CPU ---"
ps -Ao comm,%cpu,pid -r | head -n 4

echo "=========================================="
echo "Report generated successfully."
