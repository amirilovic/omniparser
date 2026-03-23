# OmniParser

Local setup for running [Microsoft OmniParser](https://github.com/microsoft/OmniParser) — a screen parsing tool that converts UI screenshots into structured elements for vision-based GUI agents.

## Prerequisites

- Python 3.12
- conda (recommended) or venv
- GPU recommended (A100/4090 for best performance), CPU works but slower

## Setup

```bash
# Clone OmniParser source
git clone https://github.com/microsoft/OmniParser.git vendor/OmniParser

# Create and activate environment
conda create -n omni python==3.12 -y
conda activate omni

# Install dependencies
pip install -r vendor/OmniParser/requirements.txt

# Download model weights (V2)
cd vendor/OmniParser
for f in icon_detect/{train_args.yaml,model.pt,model.yaml} icon_caption/{config.json,generation_config.json,model.safetensors}; do
  huggingface-cli download microsoft/OmniParser-v2.0 "$f" --local-dir weights
done
mv weights/icon_caption weights/icon_caption_florence
cd ../..
```

## Usage

```bash
conda activate omni

# Run the Gradio demo
cd vendor/OmniParser
python gradio_demo.py

# Or run the OmniParser server
python omniparserserver.py
```

## References

- [OmniParser GitHub](https://github.com/microsoft/OmniParser)
- [OmniParser V2 on Hugging Face](https://huggingface.co/microsoft/OmniParser-v2.0)
- [OmniParser V2 Blog Post](https://www.microsoft.com/en-us/research/articles/omniparser-v2-turning-any-llm-into-a-computer-use-agent/)
