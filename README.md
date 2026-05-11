# Stable Diffusion WebUI - Docker Setup

## Status
✅ Container is running and accessible at **http://localhost:7860**

## Container Details
- **Container name:** `stable-diffusion-webui`
- **Image:** `webui-docker-stable-diffusion:latest`
- **Port:** `7860` (host) → `7860` (container)
- **Status:** `Up 12 minutes`

## What was set up
- Python 3.10 inside the container (avoids your Windows Python 3.13 issues)
- AUTOMATIC1111 WebUI on the `dev` branch (includes Stability-AI fork fix)
- CPU-optimized (no GPU required)
- All dependencies pre-installed (torch, gradio, CLIP, etc.)
- Default model `v1-5-pruned-emaonly.safetensors` downloaded and loaded

## Volumes (persisted on disk)
| Host Path | Container Path | Purpose |
|-----------|---------------|---------|
| `E:\webui-docker\config\models` | `/app/models/Stable-diffusion` | Your model files |
| `E:\webui-docker\config\vae` | `/app/models/VAE` | VAE files |
| `E:\webui-docker\config\lora` | `/app/models/Lora` | LoRA models |
| `E:\webui-docker\outputs` | `/app/outputs` | Generated images |

## Management Commands
```bash
# View logs
docker logs -f stable-diffusion-webui

# Stop
docker compose down

# Start
docker compose up -d

# Restart
docker compose restart

# Shell access
docker exec -it stable-diffusion-webui bash
```

## Usage
Open your browser and go to **http://localhost:7860**

The model v1-5-pruned-emaonly is already loaded and ready to generate images.

## Notes
- First startup took ~5.5 minutes (mostly downloading the 4.27GB base model)
- Future restarts will be much faster since the model is already downloaded inside the container
- All generated images are saved to `E:\webui-docker\outputs`
- To add custom models, place `.safetensors` or `.ckpt` files in `E:\webui-docker\config\models`
