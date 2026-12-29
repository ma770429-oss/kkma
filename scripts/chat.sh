#!/usr/bin/env bash
set -euo pipefail

MODEL="${OLLAMA_MODEL:-qwen3:8b}"
OLLAMA_HOST="${OLLAMA_HOST:-http://127.0.0.1:11434}"

if [[ $# -gt 0 ]]; then
  PROMPT="$*"
  REQUEST="$(python3 - "$MODEL" "$PROMPT" <<'PY'
import json
import sys

print(json.dumps({"model": sys.argv[1], "prompt": sys.argv[2], "stream": False}))
PY
)"
  curl --fail --silent --show-error \
    "${OLLAMA_HOST}/api/generate" \
    -H "Content-Type: application/json" \
    --data "${REQUEST}" |
    python3 -c 'import json, sys; print(json.load(sys.stdin)["response"])'
else
  ollama run "${MODEL}"
fi
