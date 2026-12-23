#!/usr/bin/env bash

CONFIG_FILE="/tmp/eww_cava_config"
cat > "$CONFIG_FILE" <<EOF
[general]
bars = 24
framerate = 20

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
EOF

cava -p "$CONFIG_FILE" | sed -u 's/;//g; s/0/ /g; s/1/▂/g; s/2/▃/g; s/3/▄/g; s/4/▅/g; s/5/▆/g; s/6/▇/g; s/7/█/g'

