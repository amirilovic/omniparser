#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "==> Cloning OmniParser..."
if [ ! -d "vendor/OmniParser" ]; then
  git clone https://github.com/microsoft/OmniParser.git vendor/OmniParser
else
  echo "    Already cloned, pulling latest..."
  cd vendor/OmniParser && git pull && cd "$SCRIPT_DIR"
fi

echo "==> Installing dependencies..."
pip install -r vendor/OmniParser/requirements.txt

echo "==> Downloading model weights (V2)..."
cd vendor/OmniParser
for f in icon_detect/{train_args.yaml,model.pt,model.yaml} icon_caption/{config.json,generation_config.json,model.safetensors}; do
  huggingface-cli download microsoft/OmniParser-v2.0 "$f" --local-dir weights
done

if [ -d "weights/icon_caption" ] && [ ! -d "weights/icon_caption_florence" ]; then
  mv weights/icon_caption weights/icon_caption_florence
fi

cd "$SCRIPT_DIR"
echo "==> Done! Activate your conda env and run:"
echo "    cd vendor/OmniParser && python gradio_demo.py"
