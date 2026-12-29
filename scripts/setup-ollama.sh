#!/usr/bin/env bash
set -euo pipefail

MODEL="${OLLAMA_MODEL:-qwen3:8b}"

if ! command -v ollama >/dev/null 2>&1; then
  echo "Installing Ollama..."
  curl -fsSL https://ollama.com/install.sh | sh
fi

echo "Starting Ollama service..."
if command -v systemctl >/dev/null 2>&1 && systemctl is-system-running >/dev/null 2>&1; then
  systemctl start ollama 2>/dev/null || sudo systemctl start ollama
else
  nohup ollama serve >/tmp/ollama.log 2>&1 &
fi

for _ in {1..30}; do
  if ollama list >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

if ! ollama list >/dev/null 2>&1; then
  echo "Ollama could not start. Check /tmp/ollama.log or systemd status."
  exit 1
fi

echo "Pulling model: ${MODEL}"
ollama pull "${MODEL}"
echo "Model ready: ${MODEL}"
