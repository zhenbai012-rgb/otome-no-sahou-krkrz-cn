#!/bin/bash
T="./tools/msg-tool/msg_tool.exe"
G="D:/Game/近月少女的礼仪/近月少女的礼仪"
KEY="$G/DLL/key.fkey"
LOG="./unpack_progress.log"
: > "$LOG"
for n in 15 5 7 14 9 13 11 3 12 1 2; do
  out="./extracted/data$n"
  if [ -d "$out" ] && [ "$(find "$out" -type f | wc -l)" -gt 2 ]; then
    echo "[skip] data$n already exists" | tee -a "$LOG"
    continue
  fi
  echo "[start] data$n  $(date +%H:%M:%S)" | tee -a "$LOG"
  "$T" unpack -t qlie-pack --qlie-pack-keyfile "$KEY" "$G/GameData/data$n.pack" "$out" >"./extract_data$n.out" 2>&1
  rc=$?
  cnt=$(find "$out" -type f 2>/dev/null | wc -l)
  echo "[done] data$n rc=$rc files=$cnt  $(date +%H:%M:%S)" | tee -a "$LOG"
done
echo "ALL DONE $(date +%H:%M:%S)" | tee -a "$LOG"
