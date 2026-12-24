#!/usr/bin/env bash

CONFIG_FILE="/tmp/eww_cava_hist"
cat > "$CONFIG_FILE" <<EOF
[general]
bars = 14
framerate = 20

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 24
EOF

cava -p "$CONFIG_FILE" | awk -F';' '
BEGIN {
  blocks[0]=" "; blocks[1]="▁"; blocks[2]="▂"; blocks[3]="▃";
  blocks[4]="▄"; blocks[5]="▅"; blocks[6]="▆"; blocks[7]="▇"; blocks[8]="█";
  for (i=1; i<=14; i++) peak[i]=0;
}
{
  out = ""
  # Render 4 rows from top (row 3) to bottom (row 0)
  for (r=3; r>=0; r--) {
    line = (r==3 ? "24 ┤" : r==0 ? " 0 ┤" : "   │")
    for (b=1; b<=14; b++) {
      val = $b + 0
      if (val > peak[b]) peak[b] = val
      else if (peak[b] > 0) peak[b] -= 0.4

      row_min = r * 6
      row_max = (r + 1) * 6
      if (val >= row_max) {
        cell = "██"
      } else if (val > row_min) {
        idx = int(((val - row_min) / 6) * 8)
        cell = blocks[idx] blocks[idx]
      } else if (int(peak[b]) >= row_min && int(peak[b]) < row_max && peak[b] > 1) {
        cell = "• "
      } else {
        cell = (r % 2 == 1 ? "┈ " : "  ")
      }
      line = line cell
    }
    out = out line "\n"
  }
  out = out "   └────────────────────────────"
  gsub(/\n/, "\\n", out)
  printf "{\"hist\":\"%s\"}\n", out
  fflush()
}'

