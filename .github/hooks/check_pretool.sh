#!/usr/bin/env bash
# Companion validator for .github/hooks/pre_tool_use.json
# Usage: ./check_pretool.sh "<tool>" "<command-or-args>"

TOOL="$1"
CMD="$2"

if [ -z "$TOOL" ]; then
  echo "ERROR: missing tool name" >&2
  exit 2
fi

LOWCMD=$(echo "$CMD" | tr 'A-Z' 'a-z')

# Simple keyword-based checks (extend as needed)
for keyword in "rm -rf" "sudo" "mv /" "dd if=" "mkfs" "shutdown" "reboot" "apt-get" "apt " "docker" "scp" "ssh " "curl -s" "wget"; do
  if echo "$LOWCMD" | grep -q -- "$keyword"; then
    echo "BLOCK: contains suspicious keyword: $keyword"
    exit 1
  fi
done

if [ "$TOOL" = "run_in_terminal" ] || [ "$TOOL" = "send_to_terminal" ]; then
  # For terminal invocations, recommend explicit confirmation
  echo "WARN: terminal tool requested; require explicit user approval"
  exit 3
fi

echo "OK"
exit 0
