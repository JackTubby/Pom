#!/usr/bin/env bash
# Clean Pomodoro with progress bar, percentage, and timer

WORK_MIN=45
BREAK_MIN=10
BAR_WIDTH=30

run_timer() {
  local total=$1
  local label=$2
  local elapsed=0

  echo
  echo "$label session started"

  while [ $elapsed -le $total ]; do
    local remaining=$((total - elapsed))
    local mins=$((remaining / 60))
    local secs=$((remaining % 60))

    local percent=$((elapsed * 100 / total))
    local filled=$((percent * BAR_WIDTH / 100))
    local empty=$((BAR_WIDTH - filled))

    local bar
    bar="$(printf "%0.s█" $(seq 1 $filled))"
    local space
    space="$(printf "%0.s░" $(seq 1 $empty))"

    printf "\r%-6s [%s%s] %3d%%  %02d:%02d" \
      "$label" "$bar" "$space" "$percent" "$mins" "$secs"

    sleep 1
    ((elapsed++))
  done

  echo -e "\n$label session done!"
  notify-send "Pomodoro" "$label session done"
}

while true; do
  run_timer $((WORK_MIN * 60)) "Work"
  run_timer $((BREAK_MIN * 60)) "Break"
done
