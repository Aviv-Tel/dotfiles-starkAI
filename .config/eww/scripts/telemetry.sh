#!/usr/bin/env bash
IFACE=$(ip route get 1.1.1.1 2>/dev/null | awk '{print $5; exit}')
[ -z "$IFACE" ] && IFACE=$(ls /sys/class/net | grep -v lo | head -n1)

RX1=$(cat /sys/class/net/"$IFACE"/statistics/rx_bytes 2>/dev/null || echo 0)
TX1=$(cat /sys/class/net/"$IFACE"/statistics/tx_bytes 2>/dev/null || echo 0)
sleep 1
RX2=$(cat /sys/class/net/"$IFACE"/statistics/rx_bytes 2>/dev/null || echo 0)
TX2=$(cat /sys/class/net/"$IFACE"/statistics/tx_bytes 2>/dev/null || echo 0)

RX_KB=$(( (RX2 - RX1) / 1024 ))
TX_KB=$(( (TX2 - TX1) / 1024 ))

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')
UPTIME=$(uptime -p | sed 's/up //; s/ hours*/h/; s/ minutes*/m/; s/,//g')
KERNEL=$(uname -r | cut -d'-' -f1)

# 6-frame animated solar orbit
FRAME=$(( $(date +%s) % 6 ))
case $FRAME in
  0) ORBIT="      .  *    .     +   \n   .-----(  ☀  )-----.  \n  /   o        *      \\ \n |  ( )    [SOL]    o  |\n  \\      +        .   / \n   '-----------------'  " ;;
  1) ORBIT="    *      .    +    .  \n   .-----(  ☀  )-----.  \n  /     o        *    \\ \n |   +     [SOL]  ( )  |\n  \\  .           o    / \n   '-----------------'  " ;;
  2) ORBIT="      +      *    .     \n   .-----(  ☀  )-----.  \n  /        o       +  \\ \n |  .      [SOL]   *   |\n  \\    ( )      o     / \n   '-----------------'  " ;;
  3) ORBIT="    .    +      *     . \n   .-----(  ☀  )-----.  \n  /   *        o      \\ \n |  o      [SOL]   .   |\n  \\      ( )    +     / \n   '-----------------'  " ;;
  4) ORBIT="      *    .      +     \n   .-----(  ☀  )-----.  \n  /  o          *     \\ \n |  +      [SOL]   o   |\n  \\   .        ( )    / \n   '-----------------'  " ;;
  5) ORBIT="    +      *    .     . \n   .-----(  ☀  )-----.  \n  /     *       o     \\ \n |  ( )    [SOL]   +   |\n  \\    o         .    / \n   '-----------------'  " ;;
esac

# Corrupted eclipse override when CPU > 75%
if [ "$CPU" -gt 75 ]; then
  ORBIT="   ▄▀▄▀▄ [ ☠ ECLIPSE ] ▄▀▄▀▄ \n  ▓▒░ ───(  ●  )─── ░▒▓ \n  ▒░  CORRUPTION SURGE  ░▒ \n  ░▓▒ ───────────────── ▒▓░ \n   ▀▄▀▄▀ [ SECTOR 09 ] ▀▄▀▄▀ "
fi

jq -n -c \
  --arg cpu "$CPU" \
  --arg rx "${RX_KB} KB/s" \
  --arg tx "${TX_KB} KB/s" \
  --arg up "$UPTIME" \
  --arg kern "$KERNEL" \
  --arg orbit "$ORBIT" \
  '{cpu: ($cpu|tonumber), rx: $rx, tx: $tx, uptime: $up, kernel: $kern, orbit: $orbit}'

