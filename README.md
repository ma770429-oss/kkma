# Ollama model

This repository uses the `qwen3:8b` Ollama model. The model is downloaded
locally and is not stored in Git.

## Setup

```bash
./scripts/setup-ollama.sh
```

The script installs Ollama if needed, starts the service, and downloads
`qwen3:8b`.

## Call the model

Interactive chat:

```bash
ollama run qwen3:8b
```

Or use the repository script for a one-off prompt:

```bash
./scripts/chat.sh "Explain the repository structure"
```

HTTP API call:

```bash
curl http://127.0.0.1:11434/api/generate \
  -H "Content-Type: application/json" \
  -d '{"model":"qwen3:8b","prompt":"Hello","stream":false}'
```

Override the model for setup or calls:

```bash
OLLAMA_MODEL=llama3.2 ./scripts/setup-ollama.sh
OLLAMA_MODEL=llama3.2 ./scripts/chat.sh "Hello"
```
