#!/usr/bin/env bash
if command -v nvidia-smi &>/dev/null; then
  nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits | awk '{print $1"%"}'
elif [ -f /sys/class/drm/card0/device/gpu_busy_percent ]; then
  cat /sys/class/drm/card0/device/gpu_busy_percent | awk '{print $1"%"}'
else
  echo "N/A"
fi

