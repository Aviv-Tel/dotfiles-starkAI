#!/usr/bin/env bash

# Helper to draw an ASCII meter: LABEL [||||||||      82%]
draw_meter() {
  local label="$1" pct="$2" width=18
  local filled=$(( pct * width / 100 ))
  [ "$filled" -gt "$width" ] && filled=$width
  local empty=$(( width - filled ))
  local bar=""
  for ((i=0; i<filled; i++)); do bar+="|"; done
  for ((i=0; i<empty; i++)); do bar+=" "; done
  printf "%-3s [%s %3d%%]" "$label" "$bar" "$pct"
}

# Total CPU & Top 4 Cores
CPU_TOT=$(awk '/^cpu / {printf "%d", ($2+$4)*100/($2+$4+$5)}' /proc/stat)
CORES_OUT=""
for c in 0 1 2 3; do
  CPCT=$(awk -v core="cpu$c" '$1 == core {printf "%d", ($2+$4)*100/($2+$4+$5)}' /proc/stat 2>/dev/null)
  [ -z "$CPCT" ] && CPCT=$CPU_TOT
  LINE=$(draw_meter "C$((c+1))" "$CPCT")
  CORES_OUT+="${LINE}\n"
done

# RAM Meter
MEM_PCT=$(free -m | awk '/Mem:/ {printf "%d", $3/$2 * 100}')
MEM_STR=$(free -h | awk '/Mem:/ {print $3 "/" $2}')
MEM_BAR=$(draw_meter "MEM" "$MEM_PCT")

# Network Throughput (/sys/class/net)
IFACE=$(ip route get 1.1.1.1 2>/dev/null | awk '{print $5; exit}')
[ -z "$IFACE" ] && IFACE=$(ls /sys/class/net | grep -v lo | head -n1)
RX1=$(cat /sys/class/net/"$IFACE"/statistics/rx_bytes 2>/dev/null || echo 0)
TX1=$(cat /sys/class/net/"$IFACE"/statistics/tx_bytes 2>/dev/null || echo 0)
sleep 0.5
RX2=$(cat /sys/class/net/"$IFACE"/statistics/rx_bytes 2>/dev/null || echo 0)
TX2=$(cat /sys/class/net/"$IFACE"/statistics/tx_bytes 2>/dev/null || echo 0)
RX_KB=$(( (RX2 - RX1) * 2 / 1024 ))
TX_KB=$(( (TX2 - TX1) * 2 / 1024 ))

# Top 3 Busy Processes (like htop/cpu-cores)
PROCS=$(ps -eo comm,%cpu --sort=-%cpu | awk 'NR>1 && NR<=4 {printf "  %-14s %5.1f%%\n", substr($1,1,14), $2}')

UPTIME=$(uptime -p | sed 's/up //; s/ hours*/h/; s/ minutes*/m/; s/,//g')
KERNEL=$(uname -r | cut -d'-' -f1)

FULL_BLOCK="${CORES_OUT}${MEM_BAR} (${MEM_STR})\n──────────────────────────────────\n  PROCESS          CPU%\n${PROCS}"

jq -n -c \
  --arg cpu "$CPU_TOT" \
  --arg block "$FULL_BLOCK" \
  --arg net "▼ ${RX_KB} KB/s   ▲ ${TX_KB} KB/s" \
  --arg up "$UPTIME" \
  --arg kern "$KERNEL" \
  '{cpu: ($cpu|tonumber), block: $block, net: $net, uptime: $up, kernel: $kern}'

